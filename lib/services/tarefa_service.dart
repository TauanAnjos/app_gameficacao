import 'package:hive/hive.dart';
import '../models/tarefa_model.dart';

class TarefaService {
  static const String boxName = 'tarefas';
  late Box<TarefaModel> _box;

  Future<void> init() async {
    _box = Hive.box<TarefaModel>(boxName);
  }

  Future<void> addTarefa(TarefaModel tarefa) async {
    await _box.add(tarefa);
    await _box.flush(); // força gravação no armazenamento
  }

  List<TarefaModel> getTarefas() {
    return _box.values.toList();
  }

  Future<void> updateTarefa(TarefaModel tarefa) async {
    await tarefa.save();
    await _box.flush();
  }

  Future<void> deleteTarefa(TarefaModel tarefa) async {
    await tarefa.delete();
    await _box.flush();
  }

  Future<int> concluirTarefa(TarefaModel tarefa) async {
    final agora = DateTime.now();
    tarefa.concluida = true;
    tarefa.dataConclusao = agora;

    int pontosBase = tarefa.pontos;

    int penalidade = 0;
    if (tarefa.prazo != null && agora.isAfter(tarefa.prazo!)) {
      penalidade = (pontosBase * 0.5).toInt();
    }

    int bonusSequencia = await _calcularBonusSequencia();

    int pontosFinal = pontosBase + bonusSequencia - penalidade;
    if (pontosFinal < 0) pontosFinal = 0;

    await tarefa.save();
    await _box.flush();

    return pontosFinal;
  }

  Future<int> _calcularBonusSequencia() async {
    final ontem = DateTime.now().subtract(const Duration(days: 1));

    bool fezOntem = _box.values.any((t) {
      if (t.dataConclusao == null) return false;
      final d = t.dataConclusao!;
      return d.year == ontem.year &&
          d.month == ontem.month &&
          d.day == ontem.day;
    });

    if (fezOntem) {
      return 5;
    } else {
      return 0;
    }
  }
}
