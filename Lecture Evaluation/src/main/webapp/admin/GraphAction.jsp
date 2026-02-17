<%@page import="java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="sugang.SugangDAO"%>
<%@page import="org.json.simple.JSONObject"%>
<%@page import="org.json.simple.JSONArray"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="enrol.EnrolDAO"%>
<%@page import="enrol.EnrolDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>관리자페이지</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,700">
    <!-- https://fonts.google.com/specimen/Roboto -->
    <link rel="stylesheet" href="../css/fontawesome.min.css">
    <!-- https://fontawesome.com/ -->
    <link rel="stylesheet" href="../css/bootstrap.min.css">
    <!-- https://getbootstrap.com/ -->
    <link rel="stylesheet" href="../css/templatemo-style.css">
   	<script src="../js/jquery-3.3.1.min.js"></script>
   	<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.0/jquery-ui.js"></script>
<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.0/themes/base/jquery-ui.css">
   	
  <style>
    #chartContainer {
      position: relative;
    }
    
    #chartTitle,
    .chart-label,
    .chart-value {
      color: black; /* 글자 색을 검정색으로 설정 */
    }

    #chartTitle {
      position: absolute;
      top: -20px; /* 차트 위에 붙이기 위해 음수 값을 설정 */
      left: 0;
      right: 0;
      text-align: center; /* 가운데 정렬 설정 */
      font-size: 16px; /* 글자 크기 설정 */
      font-weight: bold; /* 글자 굵기 설정 */
    }
  </style>
   	
<%
int pageNumber = 0;
if(request.getParameter("pageNumber")!=null){
	try{
		pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
	} catch(Exception e){
		System.out.println("검색 페이지 오류");
	}
}
%>  
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body id="reportsPage">
    <div class="" id="home">
            <nav class="navbar navbar-expand-xl">
      <div class="container h-100">
        <a class="navbar-brand" href="../admin/admin.jsp">
          <h1 class="tm-site-title mb-0">인하 문화센터</h1>
        </a>
        <button
          class="navbar-toggler ml-auto mr-0"
          type="button"
          data-toggle="collapse"
          data-target="#navbarSupportedContent"
          aria-controls="navbarSupportedContent"
          aria-expanded="false"
          aria-label="Toggle navigation"
        >
          <i class="fas fa-bars tm-nav-icon"></i>
        </button>

                        <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav mx-auto h-100">
                        <li class="nav-item">
                            <a class="nav-link" href="../admin/admin.jsp">
                               	강좌관리
                            </a>
                        </li>
                       
                        
                        <li class="nav-item">
                            <a class="nav-link" href="../admin/bootgoodsWrite.jsp">
                              	 강좌추가                               
                            </a>
                        </li>                 
                        
                         <li class="nav-item">
                            <a class="nav-link" href="./bootSugangList.jsp">
                              	  수강관리
                            </a>
                        </li>
                                         
                        <li class = "nav-item">
                             <a class="nav-link" href="../admin/bootGraph.jsp">
                              	  수익현황
                            </a>
                        </li>                       	
                      
                    </ul>
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link d-block" href="../userLogout.jsp">
                               	 관리자, <b>로그아웃</b>
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

        </nav>
        <div class="container">
            <div class="row">
                <div class="col">
                    <p class="text-white mt-5 mb-5">환영합니다. <b>관리자님</b></p>
                </div>
            </div>
            <!-- row -->
			            
<%
java.util.Date stDate = null;
java.util.Date edDate = null;
java.sql.Date sqlStDate = null;
java.sql.Date sqlEdDate = null;

if (request.getParameter("stDate") != null) {
    try {
        stDate = new SimpleDateFormat("yyyy-MM-dd").parse(request.getParameter("stDate"));
        sqlStDate = new java.sql.Date(stDate.getTime());
    } catch (ParseException e) {
        System.out.println("시작일 오류");
    }
}

if (request.getParameter("edDate") != null) {
    try {
        edDate = new SimpleDateFormat("yyyy-MM-dd").parse(request.getParameter("edDate"));
        sqlEdDate = new java.sql.Date(edDate.getTime());
    } catch (ParseException e) {
        System.out.println("종료일 오류");
    }
}
  // 데이터베이스로부터 첫 번째 차트 데이터 추출 및 가공
  EnrolDAO enrolDAO = new EnrolDAO();
  ArrayList<EnrolDTO> enrolList = enrolDAO.getEnrolListAll();
  JSONArray jsonArray = new JSONArray();
  JSONArray jsonArray4 = new JSONArray();

  for (EnrolDTO enrol : enrolList) {
    if (enrol.getErFlag() != 1) {
      JSONObject item = new JSONObject();
      item.put("label", enrol.getLectureName());
      item.put("value", enrol.getPrice());
      jsonArray.add(item);
    }
  }

  String chartData = jsonArray.toString();
  
//데이터베이스로부터 네 번째 차트 데이터 추출 및 가공
  ArrayList<EnrolDTO> enrolList2 = enrolDAO.getEnrolListAllOrderByProPrice();	
  for (EnrolDTO enrol : enrolList2) {
	    if (enrol.getErFlag() != 1) {
	      JSONObject item = new JSONObject();
	      item.put("label", enrol.getProfessorName());
	      item.put("value", enrol.getProprice());
	      jsonArray4.add(item);
	    }
  }
	  String chartData4 = jsonArray4.toString();
	  
	  

  // 데이터베이스로부터 두 번째 차트 데이터 추출 및 가공
  SugangDAO sugangDAO = new SugangDAO();
  Map<String, Integer> sumMap = new LinkedHashMap<>();
  sumMap = sugangDAO.sumSugang(sqlStDate,sqlEdDate);
  JSONArray jsonArray2 = new JSONArray();

  for (Map.Entry<String, Integer> entry : sumMap.entrySet()) {
    JSONObject item = new JSONObject();
    item.put("label", entry.getKey());
    item.put("value", entry.getValue());
    jsonArray2.add(item);
  }

  String chartData2 = jsonArray2.toString();
  
  // 데이터베이스로부터 세 번째 차트 데이터 추출 및 가공    
  sumMap = sugangDAO.sumSugangRefund(sqlStDate,sqlEdDate);
  JSONArray jsonArray3 = new JSONArray();

  for (Map.Entry<String, Integer> entry : sumMap.entrySet()) {
    JSONObject item = new JSONObject();
    item.put("label", entry.getKey());
    item.put("value", entry.getValue());
    jsonArray3.add(item);
  }

  String chartData3 = jsonArray3.toString();
  

%>

<style>
  .inline-elements {
    display: inline-block;
  }
</style>
	<label for="expire_date" class="inline-elements" style="color: white;">기준일</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	<input id="expire_date" name="stDate" type="text" class="form-control validate inline-elements" data-large-mode="true" style="width: 350px; border: 1px solid white;"/>
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	<span style="color: white;">~</span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	<input id="expire_date2" name="edDate" type="text" class="form-control validate inline-elements" data-large-mode="true" style="width: 350px; border: 1px solid white;"/>
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	<a id="searchBtn" href="#" class="btn btn-info btn-sm">조회</a>


<br>
<h3 style="color: white; font-weight: bold;">수익: <%=sugangDAO.sumSugangAll(sqlStDate,sqlEdDate) %>원&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;순수익: <%=sugangDAO.getProfit(sqlStDate,sqlEdDate) %>원</h3>
<h3 style="color: red; font-weight: bold;">환불액: <%=sugangDAO.sumSugangRefundAll(sqlStDate,sqlEdDate) %>원</h3>


<br>

<div class="row">
  <div class="col-lg-6">
    <div class="chart-container">
      <div id="chartTitle">수강료 순위</div>
      <canvas id="myChart2"></canvas>
    </div>
  </div>
  <div class="col-lg-6">
    <div class="chart-container">
      <div id="chartTitle">환불한 수강료 순위</div>
      <canvas id="myChart3"></canvas>
    </div>
  </div>
</div>
<br>
<br>
<div class="row">
  <div class="col-lg-6">
    <div class="chart-container">
      <div id="chartTitle">강좌료 순위</div>
      <canvas id="myChart"></canvas>
    </div>
  </div>
  <div class="col-lg-6">
    <div class="chart-container">
      <div id="chartTitle">강사료 순위</div>
      <canvas id="myChart4"></canvas>
    </div>
  </div>
</div>


<script>
  // 첫 번째 차트 데이터 파싱
  var chartData = <%= chartData %>;
  var labels = chartData.map(function(item) {
    return item.label;
  });
  var values = chartData.map(function(item) {
    return item.value;
  });

  // 두 번째 차트 데이터 파싱
  var chartData2 = <%= chartData2 %>;
  var labels2 = chartData2.map(function(item) {
    return item.label;
  });
  var values2 = chartData2.map(function(item) {
    return item.value;
  });
  
  //세 번째 차트 데이터 파싱
  var chartData3 = <%= chartData3 %>;
  var labels3 = chartData3.map(function(item) {
    return item.label;
  });
  var values3 = chartData3.map(function(item) {
    return item.value;
  });
  
  //네 번째 차트 데이터 파싱
	var chartData4 = <%= chartData4 %>;
	var labels4 = chartData4.map(function(item) {
	  return item.label;
	});
	var values4 = chartData4.map(function(item) {
	  return item.value;
	});
  
  

  // 첫 번째 차트 생성
  var ctx = document.getElementById('myChart').getContext('2d');
  var myChart = new Chart(ctx, {
    type: 'bar',
    data: {
      labels: labels,
      datasets: [{
        label: '강좌료',
        data: values,
        backgroundColor: 'rgba(75, 192, 192, 0.2)',
        borderColor: 'rgba(75, 192, 192, 1)',
        borderWidth: 1
      }]
    },
    options: {
      responsive: true,
      scales: {
        y: {
          beginAtZero: true,
          ticks: {
            color: 'black'
          }
        },
        x: {
          ticks: {
            color: 'black'
          }
        }
      },
      plugins: {
        legend: {
          labels: {
            color: 'black'
          }
        },
        title: {
          display: false
        },
        tooltip: {
          callbacks: {
            label: function(context) {
              var label = context.label || '';
              if (label) {
                label += ': ';
              }
              label += context.parsed.y;
              return label;
            }
          }
        }
      }
    }
  });

  // 두 번째 차트 생성
  var ctx2 = document.getElementById('myChart2').getContext('2d');
  var myChart2 = new Chart(ctx2, {
    type: 'bar',
    data: {
      labels: labels2,
      datasets: [{
        label: '누적 강좌료',
        data: values2,
        backgroundColor: 'rgba(192, 75, 192, 0.2)',
        borderColor: 'rgba(192, 75, 192, 1)',
        borderWidth: 1
      }]
    },
    options: {
      responsive: true,
      scales: {
        y: {
          beginAtZero: true,
          ticks: {
            color: 'black'
          }
        },
        x: {
          ticks: {
            color: 'black'
          }
        }
      },
      plugins: {
        legend: {
          labels: {
            color: 'black'
          }
        },
        title: {
          display: false
        },
        tooltip: {
          callbacks: {
            label: function(context) {
              var label = context.label || '';
              if (label) {
                label += ': ';
              }
              label += context.parsed.y;
              return label;
            }
          }
        }
      }
    }
  });
  
  // 세 번째 차트 생성
  var ctx3 = document.getElementById('myChart3').getContext('2d');
  var myChart3 = new Chart(ctx3, {
    type: 'bar',
    data: {
      labels: labels3,
      datasets: [{
        label: '누적 강좌료',
        data: values3,
        backgroundColor: 'rgba(192, 75, 192, 0.2)',
        borderColor: 'rgba(255, 0, 0, 1)',
        borderWidth: 1
      }]
    },
    options: {
      responsive: true,
      scales: {
        y: {
          beginAtZero: true,
          ticks: {
            color: 'black'
          }
        },
        x: {
          ticks: {
            color: 'black'
          }
        }
      },
      plugins: {
        legend: {
          labels: {
            color: 'black'
          }
        },
        title: {
          display: false
        },
        tooltip: {
          callbacks: {
            label: function(context) {
              var label = context.label || '';
              if (label) {
                label += ': ';
              }
              label += context.parsed.y;
              return label;
            }
          }
        }
      }
    }
  });
  
  //네번째 차트
  // 네 번째 차트 생성
var ctx4 = document.getElementById('myChart4').getContext('2d');
var myChart4 = new Chart(ctx4, {
  type: 'bar',
  data: {
    labels: labels4,
    datasets: [{
      label: '강사료',
      data: values4,
      backgroundColor: 'rgba(192, 192, 75, 0.2)',
      borderColor: 'rgba(192, 192, 75, 1)',
      borderWidth: 1
    }]
  },
  options: {
    responsive: true,
    scales: {
      y: {
        beginAtZero: true,
        ticks: {
          color: 'black'
        }
      },
      x: {
        ticks: {
          color: 'black'
        }
      }
    },
    plugins: {
      legend: {
        labels: {
          color: 'black'
        }
      },
      title: {
        display: false
      },
      tooltip: {
        callbacks: {
          label: function(context) {
            var label = context.label || '';
            if (label) {
              label += ': ';
            }
            label += context.parsed.y;
            return label;
          }
        }
      }
    }
  }
});

$(function() {
    $("#expire_date").datepicker({
      dateFormat: "yy-mm-dd" // 선택한 날짜 형식 설정
    });
  });
  
$(function() {
    $("#expire_date2").datepicker({
      dateFormat: "yy-mm-dd" // 선택한 날짜 형식 설정
    });
  });


	// 조회 버튼 클릭 시 href 속성 설정
	document.getElementById("searchBtn").addEventListener("click", function() {
	  var stDate = document.getElementById("expire_date").value;
	  var edDate = document.getElementById("expire_date2").value;
	  var href = "./GraphAction.jsp?stDate=" + stDate + "&edDate=" + edDate;
	  this.setAttribute("href", href);
	});
</script>

						            
           
           

		


    <footer class="tm-footer row tm-mt-small">
        <div class="col-12 font-weight-light">
          <p class="text-center text-white mb-0 px-4 small">
            Copyright &copy; <b>2023</b> All rights reserved. 
            
            Design: <a rel="nofollow noopener" href="https://templatemo.com" class="tm-footer-link">Template Mo</a>
        </p>
        </div>
    </footer> 
    </div>
    <script src="js/jquery-3.3.1.min.js"></script>
    <!-- https://jquery.com/download/ -->
    <script src="js/moment.min.js"></script>
    <!-- https://momentjs.com/ -->
    <script src="js/Chart.min.js"></script>
    <!-- http://www.chartjs.org/docs/latest/ -->
    <script src="js/bootstrap.min.js"></script>
    <!-- https://getbootstrap.com/ -->
    <script src="js/tooplate-scripts.js"></script>
    
</body>

</html>