<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SucKhoe.aspx.cs" Inherits="CDIO4.SucKhoe" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Quản lý đời sống sinh viên</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e6f7e6; /* nền xanh lá nhạt */
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #2d8659;
            color: white;
            text-align: center;
            padding: 15px;
            font-size: 22px;
            font-weight: bold;
        }
        .container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 15px;
            padding: 20px;
        }
        .card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .card h3 {
            margin-top: 0;
            color: #2d8659;
        }
        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        button, .btn {
            background-color: #2d8659;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 6px;
            cursor: pointer;
        }
        button:hover, .btn:hover {
            background-color: #256d47;
        }
        .goal, .habit {
            display: flex;
            justify-content: space-between;
            margin: 6px 0;
            padding: 6px;
            border-bottom: 1px solid #eee;
        }
        .icon-btn {
            margin-left: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>Quản lý đời sống của sinh viên</header>

        <div class="container">
            <!-- BMI -->
            <div class="card">
                <h3>BMI</h3>
                <label>Cân nặng:</label>
                <asp:TextBox ID="txtWeight" runat="server" TextMode="Number" placeholder="kg"></asp:TextBox>
                <label>Chiều cao:</label>
                <asp:TextBox ID="txtHeight" runat="server" TextMode="Number" placeholder="cm"></asp:TextBox>
                <asp:Button ID="btnCheck" runat="server" Text="Kiểm tra và đánh giá" CssClass="btn" />
            </div>

            <!-- Mục tiêu -->
            <div class="card">
                <h3>Mục tiêu cho sức khỏe</h3>
                <div class="goal">
                    <span>Mục tiêu 1</span>
                    <span>
                        <button class="icon-btn">✔</button>
                        <button class="icon-btn">🗑</button>
                    </span>
                </div>
                <asp:Button ID="btnAddGoal" runat="server" Text="+ Thêm mục tiêu" CssClass="btn" />
            </div>

            <!-- Thói quen -->
            <div class="card">
                <h3>Thói quen của bạn</h3>
                <div class="habit">
                    <span>Thói quen 1</span>
                    <span><button class="icon-btn">Đánh giá</button></span>
                </div>
                <asp:Button ID="btnAddHabit" runat="server" Text="+ Thêm thói quen" CssClass="btn" />
            </div>

            <!-- Tiến độ -->
            <div class="card">
                <h3>Theo dõi tiến độ</h3>
                <p>Tiến trình của bạn:</p>
                <progress value="40" max="100"></progress>
                <p>Thống kê: 40%</p>
            </div>
        </div>
    </form>
</body>
</html>
