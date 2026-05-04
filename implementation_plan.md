# Small Business Inventory Lite - Implementation Plan

This plan details the implementation of a professional, minimalist, and clean Flutter app designed specifically for a Mobile Application Design lab evaluation. It will feature standard Material 3 (M3) components, comprehensive inline comments for the defense, and straightforward state management.

## User Review Required

> [!IMPORTANT]
> Please review this plan. Once approved, I will automatically execute the necessary commands to set up the project and generate all the source code files for you directly in `d:\Mad project`. 
>
> If you'd prefer me not to run the setup commands and just want the code directly to copy-paste yourself, let me know!

## Proposed Changes

We will use the command `flutter create inventory_app` in your workspace to initialize a fresh project, and then make the following implementations:

### Initialization & Configuration

- **[NEW] `inventory_app/pubspec.yaml` (Dependencies Updates)**
  Add the required dependencies:
  - `provider: ^6.1.2` (State management)
  - `hive: ^2.2.3` (Local database)
  - `hive_flutter: ^1.1.0` (Flutter adapters for Hive)
  - `path_provider: ^2.1.2` (To find the local data directory)
  - *Note: We will not use `build_runner` or `hive_generator` for the data model to keep the code extremely basic and simple to explain. We will write the Hive TypeAdapter manually.*

### Project Structure and Files

---
#### Models
- **[NEW] `inventory_app/lib/models/product_model.dart`**
  - Define the `Product` data model: `id`, `name`, `price`, `stockQuantity`.
  - Includes a manual `TypeAdapter` for Hive so no complex code generation is required.

---
#### State Management (Providers)
- **[NEW] `inventory_app/lib/providers/inventory_provider.dart`**
  - Manages lists of products, and operations to add, edit, delete, and record sales. Emits updates via `notifyListeners()`.
  - Integrates with Hive to save and retrieve state persistently.
  - Exposes derived data like Total Products, Total Value, and Low Stock logic.
- **[NEW] `inventory_app/lib/providers/theme_provider.dart`**
  - Simple provider to manage Light and Dark theme toggling.

---
#### User Interface (Screens)
*All screens will use a minimalist, premium Material 3 design.*
- **[MODIFY] `inventory_app/lib/main.dart`**
  - Initializes Hive databases.
  - Wrap the app in `MultiProvider` to inject the `InventoryProvider` and `ThemeProvider`.
  - Basic `MaterialApp` utilizing `ThemeData(useMaterial3: true)`.
  - Sets up standard basic navigation (using `Navigator.push` and `Navigator.pop`).

- **[NEW] `inventory_app/lib/screens/dashboard_screen.dart`**
  - The entry point after load.
  - Displays Total Products, Total Value in cards.
  - Displays a "Low Stock Alerts" list.
  - BottomNavigationBar or Drawer for navigation.

- **[NEW] `inventory_app/lib/screens/inventory_list_screen.dart`**
  - Full list of all products.
  - Search bar to filter products by name.
  - Tapping a product navigates to the Add/Edit form.

- **[NEW] `inventory_app/lib/screens/add_edit_product_screen.dart`**
  - A form screen taking inputs for Name, Price, Cost, Initial Stock.
  - Contains basic input validation.

- **[NEW] `inventory_app/lib/screens/sales_entry_screen.dart`**
  - A dropdown/list to select an item.
  - Number input to deduct quantity from `stockQuantity`.

- **[NEW] `inventory_app/lib/screens/settings_screen.dart`**
  - Information about the App.
  - Switch component to toggle the AppTheme between Light and Dark mode.

## Code Constraints Addressed
- **Readability:** All code will use basic Flutter structures (`StatefulWidget`, `StatelessWidget`, regular functions) making it simple to digest.
- **Comments:** Extensive inline comments will be embedded, explicitly stating *Why* Provider or Hive is used at various points.

## Open Questions

- Are there any specific low stock threshold limits (e.g., less than 5 items) you want hardcoded, or should it be configurable? For now, I will hardcode it to < 5 items for simplicity.
- Let me know if you approve this structure so I can start generating your lab app!

## Verification Plan

- Run `flutter pub get` and build the application to ensure it compiles without failures.
- Execute basic tests mapping through all 5 screens manually via code review.
