import 'package:flutter/material.dart';
import '../models/tarefa_model.dart';
import '../services/tarefa_service.dart';

class EditTarefaView extends StatefulWidget {
  final TarefaService tarefaService;
  final TarefaModel tarefa;

  const EditTarefaView({
    super.key,
    required this.tarefaService,
    required this.tarefa,
  });

  @override
  State<EditTarefaView> createState() => _EditTarefaViewState();
}

class _EditTarefaViewState extends State<EditTarefaView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _tituloController;
  late TextEditingController _descricaoController;
  late TextEditingController _pontosController;

  @override
  void initState() {
    super.initState();
    _tituloController = TextEditingController(text: widget.tarefa.titulo);
    _descricaoController = TextEditingController(text: widget.tarefa.descricao);
    _pontosController = TextEditingController(
      text: widget.tarefa.pontos.toString(),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _pontosController.dispose();
    super.dispose();
  }

  void _salvarAlteracoes() async {
    if (_formKey.currentState!.validate()) {
      widget.tarefa.titulo = _tituloController.text;
      widget.tarefa.descricao = _descricaoController.text;
      widget.tarefa.pontos = int.parse(_pontosController.text);

      await widget.tarefaService.updateTarefa(widget.tarefa);
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Tarefa')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Informe o título' : null,
              ),
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Informe a descrição'
                    : null,
              ),
              TextFormField(
                controller: _pontosController,
                decoration: const InputDecoration(labelText: 'Pontos'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return 'Informe os pontos';
                  if (int.tryParse(value) == null)
                    return 'Informe um número válido';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _salvarAlteracoes,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
