# **Movie Finder App**

A simple Flutter application for searching and browsing movies, created as a recruitment task.

This app uses the open [IMDb API](https://imdbapi.dev/) to fetch movie data. By default, it displays a list of top-rated movies and also allows for real-time title searching.

## **Features**

- **Movie Search:** A search bar with a 500ms debounce to search for movies by name.
- **Results List:** A clean list displaying either search results or the default Top Rated movies.
- **Movie Details:** Tapping on a list item navigates to a dedicated details screen.
- **Responsive UI:** The movie details screen adapts its layout based on the screen width (phone vs. tablet).
- **State Handling:** Full handling of loading, error, and empty-result states.

## **Tech Stack**

- **Flutter & Dart**
- **State Management:** flutter_riverpod / hooks_riverpod
- **Networking:** dio
- **API Data Models:** freezed
- **Error Handling:** result_dart
- **Testing:** flutter_test, mocktail
- **UI:** flex_color_scheme (for theming)

## **Architecture**

The project is built using a clean architecture, with a clear separation of concerns into feature-based layers:

- **data**: Contains data sources (remote), repository implementations, and API models (freezed).
- **domain**: Contains entities and abstract repository interfaces.
- **presentation**: Contains screens/widgets, Riverpod providers, and UI logic.

## Testing Strategy

The project includes a comprehensive test suite of **25 tests**, achieving **77% code coverage**.

Development followed a bottom-up approach (visible in the git history), where each logical layer was tested before the next one was built. This ensures reliability at every level:

- **Unit Tests**: For API models (`fromJson`) and entity mappers.
- **Integration Tests**: For the `MovieRepository` and `MovieRemoteDataSource` (including live API calls).
- **Provider Tests**: For all Riverpod providers (state logic).
- **Widget Tests**: For UI components, verifying state changes and user interaction.

## **Screenshots**

The application has been tested on both iOS and Android.

<table align="center">
  <tr>
    <td align="center"><b>Android (Home View with empty Search)</b></td>
    <td align="center"><b>iPhone (Search Results for incomplete query)</b></td>
  </tr>
  <tr>
    <td align="center">
      <img src="screenshots/Screenshot_Android_EmptySearch.png" alt="Empty search screen on Android" width="300">
    </td>
    <td align="center">
      <img src="screenshots/Screenshot_Iphone_Search.png" alt="Search results screen on iPhone" width="300">
    </td>
  </tr>
  
  <tr>
    <td align="center"><b>iPhone (Movie Details - Portrait view)</b></td>
    <td align="center"><b>iPhone (Movie Details - Landscape view)</b></td>
  </tr>
  <tr>
    <td align="center">
      <img src="screenshots/Screenshot_Iphone_Details.png" alt="Movie details screen on iPhone in portrait mode" width="300">
    </td>
    <td align="center">
      <img src="screenshots/Screenshot_Iphone_Details_Landscape.png" alt="Movie details screen on iPhone in landscape mode" width="500">
    </td>
  </tr>
</table>

## **Running the Project**

### **Prerequisites**

- Flutter SDK (v3.35.7)
- Dart (v3.9.2)
- An IDE (VS Code / Android Studio)

### **Steps**

1. Clone the repository:  

   ```
   git clone https://github.com/cwirex/movie-finder.git  
   cd flutter_movie_finder
   ```

2. Install dependencies:  

   ```
   flutter pub get
   ```

3. Generate Code (if needed):

   ```
   dart run build_runner build \--delete-conflicting-outputs
   ```

4. Run the app on your preferred emulator or device: 

   ```
   flutter run
   ```

## **Running Tests**

To run all unit, widget, and integration tests, use the following command:
```
flutter test
```
## **Troubleshooting**

If you encounter any issues with your Flutter environment, run:
```
flutter doctor
```
This command will help diagnose and fix common setup problems.
