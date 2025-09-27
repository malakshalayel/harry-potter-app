import 'package:harry_potter/features/books/domain/entities/book_entity.dart';

class BookModel extends Book {
  BookModel({
    required super.number,
    required super.title,
    required super.originalTitle,
    required super.releaseDate,
    required super.description,
    required super.pages,
    required super.cover,
    required super.index,
  });
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      number: json['number'],
      title: json['title'],
      originalTitle: json['originalTitle'],
      releaseDate: json['releaseDate'],
      description: json['description'],
      pages: json['pages'],
      cover: json['cover'],                      
      index: json['index'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'title': title,
      'originalTitle': originalTitle,
      'releaseDate': releaseDate,
      'description': description,
      'pages': pages,
      'cover': cover,
      'index': index,
    };
  }

  factory BookModel.fromEntity(Book book) {
    return BookModel(
      number: book.number,
      title: book.title,
      originalTitle: book.originalTitle,
      releaseDate: book.releaseDate,
      description: book.description,
      pages: book.pages,
      cover: book.cover,
      index: book.index,
    );
  }
  Book toEntity() {
    return Book(
      number: number,
      title: title,
      originalTitle: originalTitle,
      releaseDate: releaseDate,
      description: description,
      pages: pages,
      cover: cover,
      index: index,
    );
  }
}
/** {
    "number": 1,
    "title": "Harry Potter and the Sorcerer's Stone",
    "originalTitle": "Harry Potter and the Sorcerer's Stone",
    "releaseDate": "Jun 26, 1997",
    "description": "On his birthday, Harry Potter discovers that he is the son of two well-known wizards, from whom he has inherited magical powers. He must attend a famous school of magic and sorcery, where he establishes a friendship with two young men who will become his companions on his adventure. During his first year at Hogwarts, he discovers that a malevolent and powerful wizard named Voldemort is in search of a philosopher's stone that prolongs the life of its owner.",
    "pages": 223,
    "cover": "https://raw.githubusercontent.com/fedeperin/potterapi/main/public/images/covers/1.png",
    "index": 0
  }, */