# Algorithm Pattern Guide

An interactive web application for mastering coding interview patterns with visual learning and complexity explanations.

![Ruby on Rails](https://img.shields.io/badge/Ruby%20on%20Rails-7.2.2-red)
![Ruby](https://img.shields.io/badge/Ruby-3.2.3-red)
![License](https://img.shields.io/badge/License-MIT-blue)
![PWA Ready](https://img.shields.io/badge/PWA-Ready-green)

## 🚀 Features

### 📚 Comprehensive Problem Library
- **30+ carefully curated problems** across 9 algorithmic categories
- **Easy to Hard difficulty progression** with proper complexity analysis
- **Real-world applications** including system design problems

### 🎯 Pattern-Based Learning
- **Browse by algorithmic patterns** (Hash Map, Two Pointers, Dynamic Programming, etc.)
- **Cross-pattern relationships** to understand when to apply different techniques
- **Educational descriptions** for each pattern with use cases

### 🧠 Interactive Complexity Explanations
- **Smart tooltips** with detailed time/space complexity breakdowns
- **Why explanations** - understand the reasoning behind complexity analysis
- **Concrete examples** with input size calculations
- **Visual hover effects** for enhanced learning

### 💻 Modern Web Experience
- **Syntax-highlighted source code** with copy-to-clipboard functionality
- **Responsive design** that works on desktop, tablet, and mobile
- **PWA support** - install as a native app for offline studying
- **Fast search** across problems, patterns, and descriptions

## 📖 Problem Categories

| Category | Problems | Key Patterns |
|----------|----------|--------------|
| **Array & Hashing** | 5 problems | Hash Map, Two Sum, Frequency Counting |
| **Binary Search & Sorting** | 3 problems | Binary Search, Divide & Conquer |
| **Two Pointers & Sliding Window** | 6 problems | Two Pointers, Sliding Window, Optimization |
| **Stack & Queue** | 2 problems | LIFO/FIFO, Monotonic Stack |
| **Trees & Recursion** | 3 problems | DFS, BFS, Tree Traversal |
| **Graphs & Traversal** | 2 problems | Graph Algorithms, Union Find |
| **Dynamic Programming** | 4 problems | Memoization, Bottom-up DP |
| **Real World Applications** | 1 problem | System Design, Algorithms in Practice |

## 🏆 Difficulty Distribution

- **Easy**: 6 problems - Build fundamental understanding
- **Medium**: 16 problems - Develop problem-solving skills  
- **Hard**: 3 problems - Master advanced techniques (including Trapping Rain Water)

## 🛠️ Tech Stack

- **Backend**: Ruby on Rails 7.2.2
- **Frontend**: ERB templates with Tailwind CSS
- **Database**: SQLite (file-based, no setup required)
- **JavaScript**: Stimulus.js with custom tooltip interactions
- **Syntax Highlighting**: Prism.js for code display
- **PWA**: Service Worker for offline functionality

## 🚀 Quick Start

### Prerequisites
- Ruby 3.2.3 or higher
- Node.js (for asset compilation)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/algorithm-pattern-guide.git
   cd algorithm-pattern-guide
   ```

2. **Install dependencies**
   ```bash
   # Install Ruby gems
   bundle install
   
   # Install JavaScript packages (if needed)
   npm install
   ```

3. **Set up the database**
   ```bash
   # Create and migrate database
   rails db:create
   rails db:migrate
   ```

4. **Start the development server**
   ```bash
   rails server
   ```

5. **Open your browser**
   ```
   http://localhost:3000
   ```

## 📱 Usage Guide

### Browse by Categories
1. Visit the homepage to see all algorithm categories
2. Click on any category card to explore problems in that area
3. Each category shows difficulty distribution and sample problems

### Browse by Patterns  
1. Click "Browse by Pattern" on the homepage
2. Explore algorithmic patterns with problem counts
3. See which patterns commonly appear together

### Interactive Learning
1. **Hover over complexity badges** to see detailed explanations
2. **Click pattern tags** to find related problems
3. **Copy code snippets** with the built-in copy button
4. **Follow breadcrumb navigation** to explore systematically

### Search Functionality
- Use the search bar to find specific problems
- Search by problem name, description, or pattern
- Results show matching problems with full metadata

## 🎨 Key Features Deep Dive

### Smart Complexity Tooltips
Our complexity explanations go beyond just showing O(n):
- **Why**: Quick reason (e.g., "Single pass through array")
- **Detailed**: Technical explanation of the algorithm
- **Example**: Concrete numbers (e.g., "1000 elements = ~1000 operations")

### Pattern Recognition Training
Learn to identify when to use different approaches:
- **Hash Map**: O(1) lookups for frequency counting
- **Two Pointers**: Optimize array problems to O(n)
- **Binary Search**: Divide and conquer on sorted data
- **Dynamic Programming**: Avoid redundant computation

### Mobile-First Design
- Responsive layout that works on all screen sizes
- Touch-friendly interfaces for mobile learning
- PWA support for offline studying during commutes

## 🔧 Development

### Project Structure
```
app/
├── controllers/          # Rails controllers
│   ├── problems_controller.rb    # Problem browsing logic
│   └── patterns_controller.rb    # Pattern filtering logic
├── models/
│   └── problem_registry.rb      # Static problem database
├── helpers/              # Algorithm implementations
│   ├── array_hashing_examples.rb
│   ├── dynamic_programming.rb
│   ├── pointer_and_sliding_window.rb
│   └── ... (6 more modules)
└── views/               # ERB templates with Tailwind CSS
```

### Adding New Problems
1. Add implementation to appropriate helper module
2. Update `problem_registry.rb` with metadata
3. Include complexity explanations for educational value
4. Test the implementation with example inputs

### Customizing the UI
- Tailwind CSS classes for styling
- Stimulus controllers for JavaScript interactions
- ERB templates for server-side rendering
- Prism.js themes for syntax highlighting

## 🤝 Contributing

We welcome contributions! Here's how you can help:

1. **Add more problems** - Expand the problem library
2. **Improve explanations** - Make complexity explanations clearer
3. **Enhance UI/UX** - Better mobile experience, animations
4. **Add features** - Code execution, difficulty filters, user progress

### Development Setup
1. Fork the repository
2. Create a feature branch
3. Make your changes with tests
4. Submit a pull request with detailed description

## 📈 Roadmap

- [ ] **User Accounts** - Track progress and favorites
- [ ] **Code Execution** - Run code directly in the browser
- [ ] **Video Explanations** - Visual algorithm walkthroughs  
- [ ] **Practice Mode** - Timed coding challenges
- [ ] **Discussion Forums** - Community problem discussions
- [ ] **Advanced Filtering** - By company, topic, difficulty combinations

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **LeetCode** for inspiring the problem-solving approach
- **Ruby on Rails** community for excellent documentation
- **Tailwind CSS** for beautiful, responsive design utilities
- **Prism.js** for syntax highlighting capabilities

## 📧 Contact

Have questions or suggestions? Feel free to:
- Open an issue on GitHub
- Submit a pull request with improvements
- Share feedback on the learning experience

---

**Happy Coding!** 🎯 Master those interview patterns step by step.
