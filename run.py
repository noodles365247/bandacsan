import os
import subprocess
import sys
import time

def print_header(message):
    print("=" * 60)
    print(f" {message}")
    print("=" * 60)

def check_command(command, name):
    try:
        subprocess.check_call([command, '--version'], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, shell=True)
        print(f"[OK] {name} is installed.")
        return True
    except subprocess.CalledProcessError:
        print(f"[ERROR] {name} is NOT installed or not in PATH.")
        return False
    except FileNotFoundError:
        # On some systems, shell=True handles path resolution, but explicit check might fail if shell=False
        # Retry with shell=True for 'java' and 'mvn' usually works if they are in path
        print(f"[ERROR] {name} check failed.")
        return False

def main():
    print_header("BANDACSAN - AUTOMATION SCRIPT")
    
    # 1. Check Dependencies
    if not check_command('java', 'Java'):
        sys.exit(1)
    if not check_command('mvn', 'Maven'):
        # Try mvnw if mvn is not global
        if os.path.exists('mvnw') or os.path.exists('mvnw.cmd'):
            print("[INFO] Using Maven Wrapper (mvnw).")
            mvn_cmd = './mvnw' if os.name != 'nt' else 'mvnw.cmd'
        else:
            print("[ERROR] Maven not found and no wrapper available.")
            sys.exit(1)
    else:
        mvn_cmd = 'mvn.cmd' if os.name == 'nt' else 'mvn'

    # 2. Options
    print("\nSelect mode:")
    print("1. Run (Dev Mode - spring-boot:run)")
    print("2. Build & Run (Clean Install + Run)")
    print("3. Test Only")
    
    choice = input("Enter choice (1-3): ").strip()
    
    log_file = open("run.log", "w", encoding="utf-8")
    
    try:
        if choice == '3':
            print_header("RUNNING TESTS")
            subprocess.call([mvn_cmd, 'test'], stdout=sys.stdout, stderr=sys.stderr)
        
        elif choice == '2':
            print_header("BUILDING PROJECT")
            # Build
            ret_code = subprocess.call([mvn_cmd, 'clean', 'install', '-DskipTests'], stdout=log_file, stderr=subprocess.STDOUT)
            if ret_code != 0:
                print("[ERROR] Build failed. Check run.log for details.")
                sys.exit(1)
            print("[SUCCESS] Build completed.")
            
            print_header("STARTING APPLICATION")
            subprocess.call([mvn_cmd, 'spring-boot:run'], stdout=sys.stdout, stderr=sys.stderr)
            
        else: # Default to 1
            print_header("STARTING APPLICATION (DEV MODE)")
            subprocess.call([mvn_cmd, 'spring-boot:run'], stdout=sys.stdout, stderr=sys.stderr)
            
    except KeyboardInterrupt:
        print("\n[INFO] Application stopped by user.")
    except Exception as e:
        print(f"\n[ERROR] An error occurred: {e}")
    finally:
        log_file.close()
        print("\n[INFO] Process finished.")

if __name__ == "__main__":
    main()
