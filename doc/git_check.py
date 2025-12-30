import subprocess
import sys

def run_git(args):
    try:
        # Use shell=True for Windows compatibility with some git setups, but usually not needed if git is in PATH
        # Encoding utf-8 to handle Vietnamese characters if any
        result = subprocess.run(['git'] + args, capture_output=True, text=True, encoding='utf-8')
        return result.stdout.strip(), result.stderr.strip(), result.returncode
    except Exception as e:
        return "", str(e), 1

def check_sync():
    print("=== BẮT ĐẦU KIỂM TRA ĐỒNG BỘ GIT ===")
    
    # 1. Fetch latest data
    print("\n[1/5] Đang lấy dữ liệu từ Remote (git fetch)...")
    out, err, code = run_git(['fetch', 'origin'])
    if code != 0:
        print(f"Lỗi khi fetch: {err}")
        return

    # 2. Get current branch
    branch, err, _ = run_git(['branch', '--show-current'])
    if not branch:
        print("Không xác định được nhánh hiện tại.")
        return
    print(f"Nhánh hiện tại: {branch}")
    remote_ref = f"origin/{branch}"

    # 3. Check Local Status
    print("\n[2/5] Trạng thái Local (git status):")
    status_out, _, _ = run_git(['status'])
    print(status_out)

    # 4. Compare Incoming (Remote -> Local)
    print(f"\n[3/5] Code mới trên Github chưa có ở Local ({remote_ref} -> HEAD):")
    incoming_log, _, _ = run_git(['log', f'HEAD..{remote_ref}', '--oneline'])
    if incoming_log:
        print("Danh sách Commit mới:")
        print(incoming_log)
        print("\nChi tiết file thay đổi:")
        diff_stat, _, _ = run_git(['diff', '--stat', f'HEAD..{remote_ref}'])
        print(diff_stat)
    else:
        print("-> Không có commit mới nào trên Github.")

    # 5. Compare Outgoing (Local -> Remote)
    print(f"\n[4/5] Code ở Local chưa đẩy lên Github (HEAD -> {remote_ref}):")
    outgoing_log, _, _ = run_git(['log', f'{remote_ref}..HEAD', '--oneline'])
    if outgoing_log:
        print("Danh sách Commit chưa push:")
        print(outgoing_log)
    else:
        print("-> Không có commit nào chưa push (hoặc đã đồng bộ).")

    # 6. Check for divergence
    if incoming_log and outgoing_log:
        print("\n[CẢNH BÁO] Local và Remote đã bị lệch (Diverged). Cần merge hoặc rebase.")
    elif incoming_log:
        print("\n[KẾT LUẬN] Cần pull để đồng bộ code mới về.")
    else:
        print("\n[KẾT LUẬN] Local đã cập nhật (hoặc đi trước).")

if __name__ == "__main__":
    check_sync()
