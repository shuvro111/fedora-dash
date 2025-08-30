# `fedora-dash`

A simple, user-friendly Bash script to automate the installation of your favorite applications on Fedora Linux. This project leverages the **DNF** and **Flatpak** package managers to provide a one-command solution for setting up your system with a curated list of software from official repositories and Flathub.

---

## ✨ Features

- **One-Command Setup**: Get all your essential applications installed with a single command.
- **Intelligent Package Management**: Automatically handles installations from both DNF repositories and the Flathub Flatpak repository.
- **Customizable Application List**: Easily add or remove applications by editing a simple text file.
- **User-Friendly Interface**: Provides clear, color-coded logs and a real-time progress spinner to show the status of each installation.
- **Automated System Update**: Ensures your system is fully updated before installing new software to prevent dependency issues.
- **Idempotent**: The script will not reinstall applications that are already present on your system.
- **Flatpak Installation**: The script will automatically install Flatpak and configure the Flathub repository if they are not already found on your system.

---

## 📋 Prerequisites

- A fresh installation of Fedora Linux.
- An active internet connection.
- **Git is required** to clone this repository. If you don't have it installed, you can do so with the following command:

  ```bash
  sudo dnf install git
  ```

---

## 🚀 Installation & Usage

1.  **Clone the repository**:

    ```bash
    git clone [https://github.com/yourusername/fedora-dash.git](https://github.com/yourusername/fedora-dash.git)
    cd fedora-dash
    ```

2.  **Customize your apps list (Optional)**:
    Open the `apps.txt` file and add or remove application names. Ensure each app is on a new line. The script will automatically skip comments (lines starting with `#`) and blank lines. For applications available via Flatpak, add the `-flatpak` suffix.

    **`apps.txt` example:**

    ```
    # Productivity and General Apps
    mpv
    google-chrome
    spotify-flatpak

    # Development Tools
    nodejs-nvm
    bun
    ```

3.  **Run the script**:
    Make the script executable and run it from your terminal. The script will first update your system, then install Flatpak (if needed), and finally install all the applications from your list.

    ```bash
    chmod +x install-apps.sh
    ./install-apps.sh
    ```

    Alternatively, you can specify a different apps list file:

    ```bash
    ./install-apps.sh my-custom-list.txt
    ```

---

## 📜 License

This project is licensed under the MIT License. See the `LICENSE` file for details.
