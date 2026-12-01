// Edit this file to match the real CVMA library.
// Later you can replace [sampleCatalog] with data from your library system / API.

class Book {
  final String title;
  final String author;
  final String subject;
  final String shelf;
  final int copiesAvailable;
  final List<String> keywords;

  const Book({
    required this.title,
    required this.author,
    required this.subject,
    required this.shelf,
    required this.copiesAvailable,
    this.keywords = const [],
  });
}

class LibraryInfo {
  static const name = 'CVMA Library';
  static const hours = 'Open 24 hours a day, every day.\nClosed on public holidays.';
  static const borrowing =
      'To borrow, apply in person at the circulation desk. You need a valid CVMA ID card and Library pockets.\n'
      '\u2022 You are responsible for everything borrowed in your name.\n'
      '\u2022 The librarian may restrict the circulation of any item.\n'
      '\u2022 You can only be registered in one membership category.';
  static const limits =
      'Pockets and loan period by category:\n'
      '\u2022 Academic staff: up to 7 pockets, up to one semester\n'
      '\u2022 Administrative staff: up to 3 pockets, 2 weeks\n'
      '\u2022 Technical assistants: up to 3 pockets, 2 weeks\n'
      '\u2022 Postgraduate students: up to 4 pockets, 2 weeks\n'
      '\u2022 Undergraduate students: up to 2 pockets, 2 weeks';
  static const reserve =
      'Reserve section: items borrowed overnight must be returned between 8:00 and 9:00 AM the next morning.\n'
      'Reference books, reserved materials and unbound journals borrowed for photocopying must be returned immediately after copying.';
  static const lost =
      'If you lose an item, fail to return it, or return it damaged, you will be charged. Ask the circulation desk for the amount.';
  static const renewal =
      'Staff at the circulation desk can renew any item unless another borrower has requested it. Renewal is by personal application.\n'
      'If the due date has passed, you can renew only on your own request and after paying any fine.';
  static const fines =
      'If an item is overdue, you must pay any fine before it can be renewed. Charges also apply for lost or damaged items. Ask the circulation desk for the amount.';
  static const eResources =
      'Ask the librarian for access to e-books and journal databases (for example HINARI and AGORA for health and agriculture).';
  static const contact =
      'Email: cvma.library@aau.edu.et\nLocation: Addis Ababa University, College of Veterinary Medicine and Agriculture, Bishoftu.\nThe library is part of the college\u2019s Library and Technology Service.';
  static const departments =
      'The college has these units:\n\u2022 Animal Production Studies\n\u2022 Biomedical Sciences\n\u2022 Clinical Studies\n\u2022 Microbiology, Parasitology and Poultry Health\n\u2022 Veterinary Epidemiology and Public Health\n\u2022 Center for Food Security Studies\n\u2022 Veterinary Medicine Teaching Hospital';
  static const about =
      'The College of Veterinary Medicine and Agriculture of Addis Ababa University is Ethiopia\u2019s pioneer veterinary higher education institution. It began in 1963 as the School of Animal Health Assistants, became the Faculty of Veterinary Medicine in 1979, and was established as a college in 2012/13.';
}

const sampleCatalog = <Book>[
  Book(
    title: 'Veterinary Anatomy of Domestic Animals',
    author: 'Horst Erich König',
    subject: 'Anatomy',
    shelf: 'A-12',
    copiesAvailable: 2,
    keywords: ['anatomy', 'veterinary', 'animal'],
  ),
  Book(
    title: 'Veterinary Parasitology',
    author: 'M. A. Taylor',
    subject: 'Parasitology',
    shelf: 'B-04',
    copiesAvailable: 0,
    keywords: ['parasite', 'parasitology', 'worms', 'ticks'],
  ),
  Book(
    title: 'Principles of Animal Nutrition',
    author: 'P. McDonald',
    subject: 'Animal Nutrition',
    shelf: 'C-21',
    copiesAvailable: 3,
    keywords: ['nutrition', 'feed', 'feeding', 'animal'],
  ),
  Book(
    title: 'Veterinary Pathology',
    author: 'Thomas Jones',
    subject: 'Pathology',
    shelf: 'B-17',
    copiesAvailable: 1,
    keywords: ['pathology', 'disease'],
  ),
  Book(
    title: 'Crop Production and Soil Management',
    author: 'R. Singh',
    subject: 'Agriculture',
    shelf: 'D-02',
    copiesAvailable: 4,
    keywords: ['crop', 'soil', 'agriculture', 'farming'],
  ),
  Book(
    title: 'Veterinary Pharmacology and Therapeutics',
    author: 'Jim Riviere',
    subject: 'Pharmacology',
    shelf: 'B-30',
    copiesAvailable: 2,
    keywords: ['drug', 'pharmacology', 'medicine', 'therapeutics'],
  ),
];
