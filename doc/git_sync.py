import subprocess
import sys

def run_git(args, ignore_error=False):
    try:
        # Print command for transparency
        print(f"> git {' '.join(args)}")
        result = subprocess.run(['git'] + args, capture_output=True, text=True, encoding='utf-8')
        if result.stdout.strip():
            print(result.stdout)
        if result.stderr.strip():
            # Git prints progress to stderr, so we only treat it as error if return code != 0
            if result.returncode != 0 and not ignore_error:
                print(f"[ERROR] {result.stderr}")
            else:
                print(result.stderr) # Just progress info
        return result.returncode
    except Exception as e:
        print(f"[EXCEPTION] {e}")
        return 1

def sync_code():
    print("=== BẮT ĐẦU ĐỒNG BỘ CODE (COMMIT & PULL) ===")

    # 1. Commit Local Changes
    print("\n[1/3] Lưu thay đổi hiện tại (Commit)...")
    run_git(['add', '.'])
    code = run_git(['commit', '-m', 'feat: Complete Ratings, Search, Filter, and System Verification'], ignore_error=True)
    
    if code != 0:
        print("-> Không có thay đổi nào cần commit hoặc lỗi commit (có thể tiếp tục).")

    # 2. Pull from Remote
    print("\n[2/3] Kéo code mới từ Github (Pull)...")
    # Using --no-rebase to create a merge commit, preserving history of both sides
    code = run_git(['pull', 'origin', 'main', '--no-rebase'])

    if code == 0:
        print("\n[THÀNH CÔNG] Đã đồng bộ code thành công.")
    else:
        print("\n[CẢNH BÁO] Có xung đột (CONFLICT) xảy ra khi merge.")
        print("Đang kiểm tra danh sách file bị xung đột...")
        run_git(['status'])

if __name__ == "__main__":
    sync_code()
