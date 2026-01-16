class QuizModel {
  String? quizId;
  String? categoryId;
  String? title;
  String? contents;
  String? answer;
  String? status;
  String? createdAt;
  String? updatedAt;
  List<Options>? options;

  QuizModel(
      {
        this.quizId,
        this.categoryId,
        this.title,
        this.contents,
        this.answer,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.options});

  QuizModel.fromJson(Map<String, dynamic> json) {
    quizId = json['quiz_id'];
    categoryId = json['category_id'];
    title = json['title'];
    contents = json['contents'];
    answer = json['answer'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['quiz_id'] = this.quizId;
    data['category_id'] = this.categoryId;
    data['title'] = this.title;
    data['contents'] = this.contents;
    data['answer'] = this.answer;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  String? optionId;
  String? quizId;
  String? option;
  String? status;
  String? createdAt;
  String? updatedAt;

  Options(
      {
        this.optionId,
        this.quizId,
        this.option,
        this.status,
        this.createdAt,
        this.updatedAt});

  Options.fromJson(Map<String, dynamic> json) {
    optionId = json['option_id'];
    quizId = json['quiz_id'];
    option = json['option'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['option_id'] = this.optionId;
    data['quiz_id'] = this.quizId;
    data['option'] = this.option;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}