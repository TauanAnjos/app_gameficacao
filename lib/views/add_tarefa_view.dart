import 'package:flutter/material.dart';
import '../models/tarefa_model.dart';
import '../services/tarefa_service.dart';

class AddTarefaView extends StatefulWidget {
  final TarefaService tarefaService;

  const AddTarefaView({super.key, required this.tarefaService});

  @override
  State<AddTarefaView> createState() => _AddTarefaViewState();
}

class _AddTarefaViewState extends State<AddTarefaView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _pontosController = TextEditingController();

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _pontosController.dispose();
    super.dispose();
  }

  void _salvarTarefa() async {
    if (_formKey.currentState!.validate()) {
      final novaTarefa = TarefaModel(
        titulo: _tituloController.text,
        descricao: _descricaoController.text,
        pontos: int.parse(_pontosController.text),
        dataCriacao: DateTime.now(),
      );

      await widget.tarefaService.addTarefa(novaTarefa);
      Navigator.of(context).pop(true); // volta e sinaliza que salvou
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Tarefa')),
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
                onPressed: _salvarTarefa,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
