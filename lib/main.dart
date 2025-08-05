import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/tarefa_model.dart';
import 'services/tarefa_service.dart';
import 'views/add_tarefa_view.dart';
import 'views/edit_tarefa_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(TarefaModelAdapter());

  await Hive.openBox<TarefaModel>('tarefas');

  final tarefaService = TarefaService();
  await tarefaService.init();

  runApp(MyApp(tarefaService: tarefaService));
}

class MyApp extends StatelessWidget {
  final TarefaService tarefaService;

  const MyApp({super.key, required this.tarefaService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Gamificação',
      home: HomePage(tarefaService: tarefaService),
    );
  }
}

class HomePage extends StatefulWidget {
  final TarefaService tarefaService;

  const HomePage({super.key, required this.tarefaService});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<TarefaModel> tarefas;

  @override
  void initState() {
    super.initState();
    tarefas = widget.tarefaService.getTarefas();
  }

  Future<void> _abrirAddTarefa() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AddTarefaView(tarefaService: widget.tarefaService),
      ),
    );

    if (result == true) {
      _atualizarLista();
    }
  }

  Future<void> _abrirEditTarefa(TarefaModel tarefa) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            EditTarefaView(tarefaService: widget.tarefaService, tarefa: tarefa),
      ),
    );

    if (result == true) {
      _atualizarLista();
    }
  }

  void _deletarTarefa(TarefaModel tarefa) async {
    await widget.tarefaService.deleteTarefa(tarefa);
    _atualizarLista();
  }

  void _atualizarLista() {
    setState(() {
      tarefas = widget.tarefaService.getTarefas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App Gamificação')),
      body: ListView.builder(
        itemCount: tarefas.length,
        itemBuilder: (context, index) {
          final tarefa = tarefas[index];
          return ListTile(
            title: Text(tarefa.titulo),
            subtitle: Text(tarefa.descricao),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${tarefa.pontos} pts'),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _abrirEditTarefa(tarefa),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _deletarTarefa(tarefa),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirAddTarefa,
        child: const Icon(Icons.add),
      ),
    );
  }
}
