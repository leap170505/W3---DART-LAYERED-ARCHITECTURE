class Question {

  final String title;
  final List <String> choices;
  final String goodChoice;

  Question ({required this.title, required this.choices, required this.goodChoice});
}

class Answer {
  final String answerChoice ;
  final bool isGoodAnswer;

  Answer({required this.answerChoice, required this.isGoodAnswer});
}

class Quiz {
  final List <Question> question ;
  final List <Answer> _answers = [];

  Quiz(this.question);

  void addAnswer (Answer answer) {
    _answers.add(answer);
  }
  int getScore(){
    return _answers.where((a) => a.isGoodAnswer).length * 5;
  }
}

void main (){
  var q1 = Question(title:"2+2",choices:['2','3','4','5'],goodChoice: "4");
  var q2 = Question(title:"2+8",choices:['12','13','14','10'],goodChoice: "10");

  var quiz = Quiz([q1,q2]);

  quiz.addAnswer(Answer(answerChoice: "4", isGoodAnswer: false));
  quiz.addAnswer(Answer(answerChoice: "10", isGoodAnswer: true));

  print('Score:${quiz.getScore()}');
}