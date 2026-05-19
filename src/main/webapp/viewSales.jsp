 
Sale IDProduct NameQuantityTotal AmountSale Date  <!-- SALES MANAGEMENT -->

<div class="card">

    <h2 style="
        color:white;
        text-align:center;
        margin-bottom:25px;
        font-size:28px;
    ">
        🛒 Sales Management
    </h2>

    <div style="
        display:grid;
        grid-template-columns:1fr 1fr;
        gap:18px;
    ">

        <form action="addSale.jsp" method="post">

            <button type="submit"
            style="background:linear-gradient(135deg,#0f766e,#14b8a6);">

                ➕ Add Sale

            </button>

        </form>

        <form action="ViewSales" method="get">

            <button type="submit"
            style="background:linear-gradient(135deg,#1d4ed8,#60a5fa);">

                📋 View Sales

            </button>

        </form>

        <form action="deleteSale.jsp" method="post">

            <button type="submit"
            style="background:linear-gradient(135deg,#b91c1c,#ef4444);">

                🗑 Delete Sale

            </button>

        </form>

    </div>

</div> make table in neat formate for view