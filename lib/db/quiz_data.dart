
class Question{
  final String question;
  final List<String> options;
  final String answer;

  Question({
    required this.question,
    required this.options,
    required this.answer,
  });
}

// HTML QUIZ QUESTIONS
final List<Question> htmlQuestions = [
  Question(
    question: "What does HTML stand for?",
    options: [
      "HyperText Markup Language",
      "HighText Machine Language",
      "HyperText and links Markup Language",
      "Hyper Tool Multi Language"
    ],
    answer: "HyperText Markup Language",  
  ),
  Question(
    question: "Which HTML tag is used to display an image?",
    options: ["<picture>", "<img>", "<src>", "<image>"],
    answer: "<img>",
  ),
  Question(
    question: "Which tag is used for the largest heading?",
    options: ["<h6>", "<head>", "<h1>", "<heading>"],
    answer: "<h1>",
  ),
  Question(
    question: "Which attribute is used to provide a unique name to an element?",
    options: ["class", "id", "style", "type"],
    answer: "id",
  ),
  Question(
    question: "Which HTML tag is used to make text bold?",
    options: ["<bold>", "<b>", "<strong>", "<bb>"],
    answer: "<b>",
  ),
  Question(
    question: "Which tag is used to create a hyperlink in HTML?",
    options: ["<a>", "<link>", "<href>", "<hyper>"],
    answer: "<a>",
  ),
  Question(
    question: "Which tag is used to insert a line break?",
    options: ["<break>", "<lb>", "<br>", "<nl>"],
    answer: "<br>",
  ),
  Question(
    question: "Which tag is used to create an unordered list?",
    options: ["<ul>", "<ol>", "<list>", "<dl>"],
    answer: "<ul>",
  ),
  Question(
    question: "How can you make a numbered list?",
    options: ["<ul>", "<ol>", "<list>", "<nl>"],
    answer: "<ol>",
  ),
  Question(
    question: "Which tag defines a table row?",
    options: ["<td>", "<th>", "<tr>", "<table>"],
    answer: "<tr>",
  ),
  Question(
    question: "Which HTML tag is used to define an internal style sheet?",
    options: ["<style>", "<css>", "<script>", "<design>"],
    answer: "<style>",
  ),
  Question(
    question: "What is the correct HTML element for inserting a line break?",
    options: ["<lb>", "<br>", "<break>", "<newline>"],
    answer: "<br>",
  ),
  Question(
    question: "Which tag is used to define an input field in a form?",
    options: ["<input>", "<text>", "<form>", "<field>"],
    answer: "<input>",
  ),
  Question(
    question: "Which element is used to specify a footer for a document or section?",
    options: ["<bottom>", "<footer>", "<section>", "<foot>"],
    answer: "<footer>",
  ),
  Question(
    question: "Which HTML tag is used to define emphasized text?",
    options: ["<italic>", "<i>", "<em>", "<strong>"],
    answer: "<em>",
  ),
  Question(
    question: "How can you make text italic in HTML?",
    options: ["<italic>", "<i>", "<em>", "<it>"],
    answer: "<i>",
  ),
  Question(
    question: "Which tag is used to define a paragraph?",
    options: ["<p>", "<para>", "<pg>", "<text>"],
    answer: "<p>",
  ),
  Question(
    question: "What is the correct HTML tag for inserting a background image?",
    options: ["<background>", "<body background='...'>", "<bg>", "<img>"],
    answer: "<body background='...'>",
  ),
  Question(
    question: "What is the correct HTML element for playing video files?",
    options: ["<media>", "<movie>", "<video>", "<play>"],
    answer: "<video>",
  ),
  Question(
    question: "Which tag is used to define a list item?",
    options: ["<item>", "<li>", "<ul>", "<list>"],
    answer: "<li>",
  ),
];

// JS QUIZ QUESTIONS

final List<Question> jsQuestions = [
  Question(
    question: "Which company developed JavaScript?",
    options: ["Microsoft", "Netscape", "Google", "IBM"],
    answer: "Netscape",
  ),
  Question(
    question: "Which symbol is used for comments in JavaScript?",
    options: ["//", "#", "/*", "--"],
    answer: "//",
  ),
  Question(
    question: "Inside which HTML element do we put the JavaScript?",
    options: ["<script>", "<js>", "<scripting>", "<javascript>"],
    answer: "<script>",
  ),
  Question(
    question: "How do you declare a variable in JavaScript?",
    options: ["var name;", "variable name;", "v name;", "string name;"],
    answer: "var name;",
  ),
  Question(
    question: "What is the correct way to write 'Hello World' in an alert box?",
    options: [
      "msgBox('Hello World');",
      "alert('Hello World');",
      "msg('Hello World');",
      "alertBox('Hello World');"
    ],
    answer: "alert('Hello World');",
  ),
  Question(
    question: "How do you create a function in JavaScript?",
    options: [
      "function myFunction()",
      "def myFunction()",
      "create myFunction()",
      "func myFunction()"
    ],
    answer: "function myFunction()",
  ),
  Question(
    question: "How do you call a function named 'myFunction'?",
    options: [
      "call myFunction()",
      "myFunction()",
      "call function myFunction()",
      "Call.myFunction()"
    ],
    answer: "myFunction()",
  ),
  Question(
    question: "How do you write an IF statement in JavaScript?",
    options: [
      "if i == 5 then",
      "if (i == 5)",
      "if i = 5",
      "if i == 5 then end"
    ],
    answer: "if (i == 5)",
  ),
  Question(
    question: "How does a WHILE loop start?",
    options: [
      "while (i <= 10)",
      "while i <= 10",
      "while (i <= 10; i++)",
      "loop while i <= 10"
    ],
    answer: "while (i <= 10)",
  ),
  Question(
    question: "How can you add a comment in JavaScript?",
    options: [
      "// This is a comment",
      "<!-- This is a comment -->",
      "# This is a comment",
      "' This is a comment"
    ],
    answer: "// This is a comment",
  ),
  Question(
    question: "Which operator is used to assign a value to a variable?",
    options: ["-", "=", "==", "==="],
    answer: "=",
  ),
  Question(
    question: "How do you write 'Hello World' to the console?",
    options: [
      "print('Hello World');",
      "console.log('Hello World');",
      "echo('Hello World');",
      "log.console('Hello World');"
    ],
    answer: "console.log('Hello World');",
  ),
  Question(
    question: "Which event occurs when the user clicks on an HTML element?",
    options: ["onmouseover", "onchange", "onclick", "onmouseclick"],
    answer: "onclick",
  ),
  Question(
    question: "How do you find the length of a string in JavaScript?",
    options: [
      "lengthOfString()",
      "string.length",
      "string.len()",
      "getLength(string)"
    ],
    answer: "string.length",
  ),
  Question(
    question: "Which keyword is used to define a constant in JavaScript?",
    options: ["const", "constant", "let", "var"],
    answer: "const",
  ),
  Question(
    question: "Which method is used to round a number to the nearest integer?",
    options: ["Math.floor()", "Math.round()", "Math.random()", "Math.ceil()"],
    answer: "Math.round()",
  ),
  Question(
    question: "What will `typeof null` return in JavaScript?",
    options: ["object", "null", "undefined", "number"],
    answer: "object",
  ),
  Question(
    question: "Which symbol is used for strict equality comparison?",
    options: ["==", "===", "=", "!="],
    answer: "===",
  ),
  Question(
    question: "Which built-in method combines two or more arrays?",
    options: ["concat()", "merge()", "combine()", "append()"],
    answer: "concat()",
  ),
  Question(
    question: "How do you write a comment that spans multiple lines?",
    options: [
      "/* This is \n a comment */",
      "// This is \n a comment",
      "# This is a comment",
      "<!-- This is a comment -->"
    ],
    answer: "/* This is \n a comment */",
  ),
];