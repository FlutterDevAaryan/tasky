# Tasky - Task Management System

A beautiful and professional Flutter application for managing tasks with role-based access control.

## 🎨 Features

### Authentication
- **Login/Signup Screen**: Beautiful gradient UI with form validation
- **Email & Password fields** with proper validation
- **Toggle between Login and Signup** modes
- **Smooth animations** and transitions

### Role-Based Dashboard
The system supports four different user roles with specific permissions:

#### 👑 Owner/Admin View
- **View all tasks** in the system
- **Assign tasks to contractors** with detailed forms
- **Task management** with full administrative access
- **Beautiful task cards** with status indicators

#### 🔧 Contractor View
- **View tasks assigned by Owner/Admin**
- **Manage employee assignments** to tasks
- **Add/Remove employees** from task teams
- **Team management interface** with employee selection

#### 👥 Employee View
- **View assigned tasks** only
- **Update task status** (To Do → In Progress → Done)
- **Task progress tracking**
- **Clean, focused interface**

## 🎯 Screens & Components

### 1. Authentication Screen (`lib/screens/auth_screen.dart`)
- Gradient background with animated card
- Form validation for email and password
- Toggle between login and signup modes
- Professional UI with proper spacing and typography

### 2. Role Selection Screen (`lib/screens/role_selection_screen.dart`)
- Grid layout with role cards
- Visual role indicators with icons and colors
- Easy role switching for testing different views

### 3. Dashboard Screen (`lib/screens/dashboard_screen.dart`)
- Role-based task filtering
- Dynamic header with user information
- Action buttons based on user permissions
- Empty state handling

### 4. Task Card Widget (`lib/widgets/task_card.dart`)
- Beautiful card design with gradients
- Status indicators with colors and icons
- Deadline tracking with visual alerts
- Role-specific action buttons

### 5. Assign Task Dialog (`lib/widgets/assign_task_dialog.dart`)
- Modal form for creating new tasks
- Date picker for deadline selection
- Form validation
- Professional dialog design

### 6. Manage Employees Dialog (`lib/widgets/manage_employees_dialog.dart`)
- Employee selection interface
- Visual feedback for selected employees
- Team management functionality
- Summary information

## 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── user.dart                      # User model with roles
│   └── task.dart                      # Task model with status
├── screens/
│   ├── auth_screen.dart               # Login/Signup screen
│   ├── role_selection_screen.dart     # Role selection interface
│   └── dashboard_screen.dart          # Main dashboard
├── widgets/
│   ├── task_card.dart                 # Task display component
│   ├── assign_task_dialog.dart        # Task creation dialog
│   └── manage_employees_dialog.dart   # Employee management dialog
└── styles/
    └── app_styles.dart                # Centralized styling
```

## 🎨 Design Features

### Color Scheme
- **Primary**: Purple gradient (#667eea → #764ba2 → #f093fb)
- **Status Colors**: 
  - To Do: Orange
  - In Progress: Blue
  - Done: Green
- **Professional grays** for text and backgrounds

### UI Components
- **Rounded corners** throughout the app
- **Gradient backgrounds** for visual appeal
- **Card-based layouts** with shadows
- **Consistent spacing** and typography
- **Smooth animations** and transitions

### Responsive Design
- **Adaptive layouts** for different screen sizes
- **Proper padding** and margins
- **Scrollable content** where needed
- **Touch-friendly** button sizes

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd tasky
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🧪 Testing Different Roles

1. **Login** with any email and password
2. **Select a role** from the role selection screen
3. **Explore the dashboard** with role-specific features:
   - **Owner/Admin**: Create new tasks
   - **Contractor**: Manage employee assignments
   - **Employee**: Update task status

## 📱 Demo Data

The app includes sample data for demonstration:
- **Sample tasks** with different statuses
- **Mock employees** for team management
- **Realistic deadlines** and descriptions

## 🔧 Technical Details

### State Management
- **Local state** with `setState()` for simplicity
- **Mock data** for demonstration purposes
- **Ready for backend integration**

### Navigation
- **MaterialPageRoute** for screen transitions
- **Proper back navigation** handling
- **Route management** for authentication flow

### Validation
- **Email format validation**
- **Required field validation**
- **Password length requirements**

## 🎯 Future Enhancements

- **Backend integration** with real authentication
- **Real-time updates** with WebSocket
- **Push notifications** for task updates
- **File attachments** for tasks
- **Advanced filtering** and search
- **Dark mode** support
- **Offline support** with local storage

## 📄 License

This project is created for demonstration purposes and can be extended for production use.

---

**Built with ❤️ using Flutter**
