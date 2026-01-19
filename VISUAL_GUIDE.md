# Product Manager App - Visual Guide

## App Structure

```
┌─────────────────────────────────────────┐
│          Product Manager App            │
│        (Material Design 3)              │
└─────────────────────────────────────────┘
           │
           ├─ MyApp (Root Widget)
           │  ├─ Light Theme
           │  └─ Dark Theme (Toggle)
           │
           └─ ProductManagementApp (Navigator)
              │
              ├─ Screen 1: ProductListScreen
              │  ├─ ReorderableListView
              │  ├─ Dismissible Items
              │  └─ AnimatedFAB
              │
              ├─ Screen 2: AddProductScreen
              │  ├─ Form Validation
              │  ├─ 4 Fields
              │  ├─ AnimatedButton
              │  └─ AnimatedOutlinedButton
              │
              └─ Screen 3: ProductDetailsScreen
                 ├─ Product Header
                 ├─ Category Badge
                 ├─ Stock Info
                 ├─ Inventory Value
                 └─ AnimatedOutlinedButton (Back)
```

## Screen Flow Diagram

```
         ProductListScreen
              │
              ├──→ Tap Product → ProductDetailsScreen
              │                        │
              │                   [Back Button]
              │                        │
              │    ◄────────────────────┘
              │
              └──→ FAB → AddProductScreen
                           │
                    [Add] / [Cancel]
                           │
                           ├→ [Add] → Adds to list
                           │          Confirmation
                           │          Returns to List
                           │
                           └→ [Cancel] → Returns to List
```

## Animation System

### 1. AnimatedButton (Add Product)
```
Normal State              Press State
┌─────────┐            ┌──────┐
│  BLUE   │     →      │ BLUE │ (smaller, glowing)
│ BUTTON  │            │ BTN  │
└─────────┘            └──────┘

Properties Animated:
- Scale: 1.0 → 0.92
- Elevation: 0 → 8
- Opacity: 1.0 → 0.8
- Glow: Blue shadow effect
```

### 2. AnimatedOutlinedButton (Cancel)
```
Normal State              Press State
┌─────────┐            ┌──────┐
│RED TEXT │     →      │ RED  │ (smaller, glowing)
│ BORDER  │            │ TXT  │
└─────────┘            └──────┘

Properties Animated:
- Scale: 1.0 → 0.95
- Opacity: 1.0 → 0.7
- Glow: Red shadow effect
```

### 3. AnimatedFAB (Add Product)
```
Floating Position          Pressed
    ◯               →      ◯ ← rotated, scaled
   [+]                    [+]

Properties Animated:
- Scale: 1.0 → 0.85 (elastic)
- Rotation: 0 → 0.3 radians
- Elevation: 6 → 12
- Glow: Blue shadow effect
```

## Product List Item Layout

```
┌─────────────────────────────────────────┐
│ ┌──┐  Product Name              $Price  │
│ │LT│  Category | Qty Units       ···    │
│ │LP│  Stock: XX units                   │
│ └──┘                                    │
└─────────────────────────────────────────┘
  ▲
  └─ Left Avatar (Gradient initial)
     
  Swipe Right-to-Left
  ─────────────────→  Red background appears
                      with delete icon
```

## Product Details Screen Layout

```
┌──────────────────────────────────┐
│      Product Name                │
│      ¥ Price                     │
│  (Gradient Blue Header)          │
├──────────────────────────────────┤
│ Category                         │
│ ┌──────────────────────────────┐ │
│ │ Electronics  │                │ │
│ └──────────────────────────────┘ │
├──────────────────────────────────┤
│ Stock Information                │
│ ┌──────────────────────────────┐ │
│ │ Available Units: XX           │ │
│ │                     [📦 Icon] │ │
│ └──────────────────────────────┘ │
├──────────────────────────────────┤
│ Inventory Value                  │
│ ┌──────────────────────────────┐ │
│ │ Total: ¥ XXX                 │ │
│ │                     [💰 Icon] │ │
│ └──────────────────────────────┘ │
├──────────────────────────────────┤
│      [Back to Products]          │ (Blue Button)
└──────────────────────────────────┘
```

## Form Validation Flow

```
User Input
    │
    ├─→ Product Name
    │   ├─ Empty? ✗ "Required"
    │   └─ < 3 chars? ✗ "Min 3 chars"
    │
    ├─→ Price
    │   ├─ Empty? ✗ "Required"
    │   ├─ Not number? ✗ "Invalid price"
    │   └─ ≤ 0? ✗ "Must be > 0"
    │
    ├─→ Category
    │   ├─ Empty? ✗ "Required"
    │   └─ Selected? ✓
    │
    ├─→ Quantity
    │   ├─ Empty? ✗ "Required"
    │   ├─ Not integer? ✗ "Invalid quantity"
    │   └─ < 0? ✗ "Cannot be negative"
    │
    └─→ All Valid? ✓ SUBMIT
        └─ Product Added
            SnackBar: "Confirm"
            Navigate: Back to List
```

## Theme Toggle System

```
AppBar (Light Mode)
┌──────────────────────────────┐
│ [☀️] Product Manager      ≡ │
└──────────────────────────────┘
    │
    └─ Click [☀️] (Sun Icon)
    │
    ▼
AppBar (Dark Mode)
┌──────────────────────────────┐
│ [🌙] Product Manager      ≡ │
└──────────────────────────────┘
    │
    └─ Click [🌙] (Moon Icon)
    │
    ▼
Back to Light Mode
```

## Dark Mode Text Colors

```
LIGHT MODE              DARK MODE
─────────────────────────────────────
Black Text      →       White Text
Gray Labels     →       Light Gray
White Cards     →       Dark Cards
Light Hover     →       Dark Hover
```

## Navigation State Diagram

```
┌─────────────┐
│   MyApp     │
│ (Init Env)  │
└──────┬──────┘
       │
       ▼
┌────────────────────────────────────┐
│  ProductManagementApp              │
│  (Holds product list state)        │
└────────────────────────────────────┘
       │
       ├─→ Route: '/'
       │   ProductListScreen
       │   ├─ onTap: Navigate to Details
       │   └─ FAB: Navigate to Add
       │
       ├─→ Route: '/add'
       │   AddProductScreen
       │   ├─ onSubmit: _addProduct()
       │   └─ onCancel: pop()
       │
       └─→ Route: '/details'
           ProductDetailsScreen
           └─ onBack: pop()
```

## Data Flow

```
USER ACTION          STATE UPDATE          UI CHANGE
───────────────────────────────────────────────────────

1. Click FAB
   └─ Navigate('/add')
                     └─ ShowAddForm()
                                   └─ AddProductScreen appears

2. Fill & Submit
                     └─ _addProduct(product)
                        setState()
                                   └─ Product added to list

3. Navigate back
                     └─ products list updated
                                   └─ New item visible

4. Swipe to delete
                     └─ _removeProduct(index)
                        setState()
                                   └─ Item removed
                                      SnackBar shown

5. Reorder items
                     └─ _reorderProducts(newList)
                        setState()
                                   └─ List order changed
```

## Performance Optimization

✅ **Animation Controller** - Properly disposed to prevent memory leaks  
✅ **ScrollController** - Managed for smooth scrolling  
✅ **Form Validation** - Client-side, instant feedback  
✅ **Material Design 3** - Built-in optimization  
✅ **ValueKey** - Efficient list updates  
✅ **Dismissible** - Hardware-accelerated animations  

---

**This visual guide shows how all components work together to create a smooth, responsive Product Manager application.** 🎨
