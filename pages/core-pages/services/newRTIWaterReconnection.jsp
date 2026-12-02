<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:directive.include file="/pages/common/include.jsp" />
<jsp:directive.include file="/pages/core-pages/nmc_user/dashboard/header.jsp" />
<jsp:directive.page import="com.mars.common.utils.Constants" />
<jsp:directive.page import="com.mars.common.utils.CommonUtils" />
		<jsp:directive.page import="com.mars.rti.utils.CoreConstants" />



<head>
    <title>Nagpur Municipal Corporation</title>
    <meta charset="utf-8">

    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="L1tBXJBCG7Qg3zc8hd8zkv3US8Yq8R7ihDGuzHIc" />
    <script src="https://code.jquery.com/jquery-3.6.3.min.js" integrity="sha256-pvPw+upLPUjgMXY0G+8O0xUf+/Im1MZjXxxgOcBQBXU=" crossorigin="anonymous"></script>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
<!-- CSS only -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet"
integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
<script src="jquery-3.6.1.min.js"></script>
<!-- JavaScript Bundle with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
crossorigin="anonymous"></script>
<script src="Vjdog.js"></script>
<script src="https://code.jquery.com/jquery-3.6.1.js"></script>
 <script type="text/javascript"
	src="<c:out value=" ${contextRoot}" />/scripts/jquery/jquery.ajaxfileupload.js"></script>
	<link rel="stylesheet" href="<c:out value=" ${contextRoot}" />/pages/core-pages/nmc_user/css/bootstrap.min.css">
<link rel="stylesheet" type="text/css" href="<c:out value=" ${contextRoot}" />/pages/core-pages/nmc_user/css/style2.css" /> 
<script src="https://cdn.jsdelivr.net/npm/jquery-validation@1.19.5/dist/jquery.validate.js"></script>
<%
pageContext.setAttribute("DATE_FORMAT", Constants.DATE_FORMAT);
pageContext.setAttribute("SESSION_TOKEN_KEY", Constants.SESSION_TOKEN_KEY);
pageContext.setAttribute("STATUS_NO_LABEL", Constants.STATUS_NO_LABEL);
pageContext.setAttribute("STATUS_YES_LABEL", Constants.STATUS_YES_LABEL);
pageContext.setAttribute("STATUS_NO", Constants.STATUS_NO);
pageContext.setAttribute("STATUS_YES", Constants.STATUS_YES);
pageContext.setAttribute("UPLOAD_PATH", CoreConstants.UPLOAD_PATH);

///pageContext.setAttribute("statusList", CommonUtils.getStatus());
%>

<script>
function showCustomAlert(message) {
    // Dynamically create modal elements
    var overlay = $('<div class="custom-alert-overlay"></div>');
    var modal = $('<div class="custom-alert-modal"></div>');
    //var closeBtn = $('<span class="custom-alert-close-btn" onclick="closeCustomAlert()">&times;</span>');
    var content = $('<div id="custom-alert-content"></div>');

    // Append elements to modal
    //modal.append(closeBtn);
    modal.append(content);
    overlay.append(modal);

    // Set content
    content.html(message);

    // Append overlay to body and display
    $('body').append(overlay);
    overlay.fadeIn();
}

function closeCustomAlert() {
    // Remove overlay when closing
    $('.custom-alert-overlay').fadeOut(function() {
        $(this).remove();
    });
}


    $(function () {
        $("#cin").on('change', function (event) {
            var cinValue = this.value;

            if (cinValue.length !== 8) {
                return false;
            }

            // Send a POST request to the server
            $.ajax({
                type: "POST",
                url: "${pageContext.request.contextPath}/rtsapplication/getReconnectionApplicationDetails.do?cinNo=" + cinValue,
                dataType: "json",
                async: false,
                success: function (data) {
                    $("#zone").val(data.zone);
                    $("#consName").val(data.consumername);
	            	$("#esr").val(data.esr);
                    $("#consAddress").val(data.address);
                    $("#meterNo").val(data.meterno);
                    $("#meterTapSize").val(data.meterTapSize);
                    $("#category").val(data.category);
                    $("#balance_arrears").val(data.balance_arrears);
                    $("#cut_off_date").val(data.cut_off_date);
                    $("#contact_no").val(data.contact_no);
                    $("#email_id").val(data.email_id);
                    $("#cin").prop('readonly',true);

                    
                    var errorMessage = data.errormsg;
                    if(errorMessage!='' && errorMessage!=undefined){
                        alert(errorMessage);
                        $("#cin").prop('readonly',false);
                        $("#cin").val('');



                    }
                    // Check the balance_arrears and show appropriate alert
                    if (data.balance_arrears > 0) {
                        showCustomAlert("Clear your dues before proceeding with further procedures. <br> Your balance arrears: Rs." + data.balance_arrears + "/- <br> To pay your balance arrears, please use the following secure link: <a href='https://www.ocwindia.com//consumer_corner/' target='_blank'><br><button style='padding: 10px 16px; background-color: darkslategray; color: #fff; border:2px solid #a2bfde; border-radius: 4px; cursor: pointer; font-size: 14px; transition: background-color 0.3s;margin-top: 10px;'>Pay Now</button></a><br><br><button class='btn btn-primary btn_sm' type='button' id='submitBtn' value='Save'><i class='fa-solid fa-check'></i> <a href='<c:out value="${contextRoot}"/>/ws/nmc/dashboard/waterDepartment.do' style='color: ivory;'>Back to home</a></button>");
                    } 
                        if (data.email_id === "0") {
                            $("#email_id").val("");                       
                        document.getElementById("email_id").readOnly = false;
                        document.getElementById("email_id").setAttribute("required", "true");
                    }

                    if (data.contact_no === "0") {
                    	$("#contact_no").val("");
                        document.getElementById("contact_no").readOnly = false;
                        document.getElementById("contact_no").setAttribute("required", "true");
                    }
                    
                    
                },
                error: function(jqXHR, textStatus, errorThrown) {
                    $("#zone").val('');
                    $("#consName").val('');
	            	$("#esr").val('');
                    $("#consAddress").val('');
                    $("#meterNo").val('');
                    $("#meterTapSize").val('');
                    $("#category").val('');
                    $("#balance_arrears").val('');
                    $("#cut_off_date").val('');
                    $("#contact_no").val('');
                    $("#email_id").val('');
                  
                    
                    document.getElementById("cin").setAttribute("required", "true");
                    document.getElementById("zone").setAttribute("required", "true");
                    document.getElementById("consName").setAttribute("required", "true");
                    document.getElementById("consAddress").setAttribute("required", "true");
                    document.getElementById("meterNo").setAttribute("required", "true");
                    document.getElementById("meterTapSize").setAttribute("required", "true");
                    document.getElementById("cut_off_date").setAttribute("required", "true");
                    document.getElementById("category").setAttribute("required", "true");
                    document.getElementById("balance_arrears").setAttribute("required", "true");
                    document.getElementById("contact_no").setAttribute("required", "true");
                    document.getElementById("email_id").setAttribute("required", "true");


                    alert("Record Not Found! Please Enter Valid CAN No.");
                }
            });
        });
    });
</script>
<script>
//Check if existing email value is "0"
if ("${waterReconnection.email}" === "0") {
    // If yes, remove 'readonly' attribute and add 'required' attribute
    document.getElementById("email_id").readOnly = false;
    document.getElementById("email_id").setAttribute("required", "true");
}

// Check if existing mobile number value is "0"
if ("${waterReconnection.mobileNo}" === "0") {
    // If yes, remove 'readonly' attribute and add 'required' attribute
    document.getElementById("contact_no").readOnly = false;
    document.getElementById("contact_no").setAttribute("required", "true");
}

</script>


<div class="overlay" id="custom-alert-overlay">
    <div class="modal">
        <span class="close-btn" onclick="closeCustomAlert()">&times;</span>
        <div id="custom-alert-content"></div>
    </div>
</div>

<style>
    /* Overlay */
    .custom-alert-overlay {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.5);
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }

    /* Modal */
    .custom-alert-modal {
            background-color: aliceblue;
    color: #333;
    padding: 20px;
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
    text-align: center;
    font-family: math;
    max-width: 750px;
    margin-left: 420px;
    margin-top: 300px;
    font-size: larger;
}

    /* Close button */
    .custom-alert-close-btn {
        cursor: pointer;
        position: absolute;
        top: 100px;
        right: 100px;
        font-size: 20px;
        color: #333;
    }
</style>

<style>

.prompt {
	background-color: #f2f2f2;
	border: 1px solid black;
	padding: 20px;
	margin: 10px;
}

label {
	font-weight: 600;
}

h3 {
	font-weight: 500;
}
</style>
<style>

@page {
  size: legal landscape; /* Landscape orientation for Legal size */
}
@media print {
  body {
    transform: scale(0.9); /* Adjust the scale factor as needed */
    transform-origin: center center;
  }

}

 @page {
     size: auto ;
     }
</style>

</head>

<body>
    <form id="CanDetails" class="needs-validation" novalidate>
	<div class="container-fluid mt-2" style="width: 190vh">
            
            <div class="printable">
                <h3  class="text-center">Application Form For Reconnection Of Water Line (पुन:जोडणी करणे अर्ज)</h3>
            </div>
             <h6 style="background-color:#dce2e8; padding:10px;" class=" mt-3 rounded-2"><strong> Application Form
                    Details (अर्ज तपशील)</strong></h6>




           

            <div class="row">
            	<input type="hidden" name="str" value="<c:out value='${str}'/>">
			<input type="hidden" name="serviceId" value="<c:out value='${serviceId}'/>">
			<input type="hidden" name="fields" value="<c:out value='${fields_aps}'/>">
			<input type="hidden" name="distric" value="<c:out value='${distric}'/>">
			<input type="hidden" name="trackid" value="<c:out value='${trackid}'/>">
			<input type="hidden" name="user" value="<c:out value='${user}'/>">
			<input type="hidden" name="mobile" value="<c:out value='${mobile}'/>">
			<input type="hidden" name="name" value="<c:out value='${name}'/>">
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">CAN No. (CAN क्र.)<span
						class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="cin" placeholder=""
						name="cinNo"
						value="${responseData.getData().get(0).getContractAccountNo()}"
						pattern="[0-9]{8}" maxlength="8" required>
					<div class="invalid-feedback">Please Enter Valid CAN No.</div>

                       
                        </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Zone No. (झोन क्र.)<span
						class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired "
						style="background-image: none;" id="zone" name="zoneNo"
						value="${zoneName}" required readonly>

					<div class="invalid-feedback">Please Select Zone No.</div>
                    
                    </div>
                </div>
 				<div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">ESR<span class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="esr" name="esr"
						value="${responseData.getData().get(0).getEsr()}" required readonly>
					<div class="invalid-feedback">Please Enter Valid ESR.</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Consumer Name
						(ग्राहकाचे नाव)<span class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="consName" name="consumerName"
						value="${responseData.getData().get(0).getConsumerName()}"
						pattern="^([A-Za-z]{0,})([A-Za-z]{1,}\s?)+$" required readonly>
					<div class="invalid-feedback">Please Enter Valid Consumer
						Name.</div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label lbleng">Meter No. (मीटर
						क्र.)<span class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="meterNo" name="meterNo"
						value="${responseData.getData().get(0).getMeterNo()}" required readonly>
					<div class="invalid-feedback">Please Enter Valid Meter No.</div>
                    </div>
                </div>
                
                <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label lbleng">Tap Size in mm.(टॅपचा आकार)<span class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="meterTapSize" name="tap_size"
						placeholder="Tap Size in mm." value="${responseData.getData().get(0).getMeterNo()}" required readonly>
							<div class="invalid-feedback">Please Enter Valid Tap Size.</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label lbleng">Category (श्रेणी)<span class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="category" name="category"
								value="${responseData.getData().get(0).getCategory()}" required readonly>
							<div class="invalid-feedback">Please Enter Valid Category.</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label lbleng">Balance Arrears (शिल्लक थकबाकी)<span class="text-danger" style="color: red;">*</span>
					</label> 
					<input type="text" class="form-control waterRequired"
						style="background-image: none;" id="balance_arrears" name="balance_arrears"
						value="${responseData.getData().get(0).getMeterNo()}" required readonly>
							<div class="invalid-feedback">Please Enter Valid Meter No.</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3" style="margin-top:37px;">
                        <label for="" class="form-label lbleng">Cut Off Date (कट ऑफ तारीख)<span class="text-danger" style="color: red;">*</span>
					</label> <input type="text" class="form-control waterRequired"
						style="background-image: none;" id="cut_off_date" name="cut_off_date"
						value="${responseData.getData().get(0).getMeterNo()}" required readonly>
					<div class="invalid-feedback">Please Enter Valid Meter No.</div>
                    </div>
                </div>
                
                
					<div class="col-md-3">
                    <div class="mb-3" style="margin-top:37px;">

                        <label for="email" class="form-label lbleng"> Consumer Email Id (ग्राहकाचे ई - मेल आयडी)<span class="text-danger" >*</span> </label>
                        <input type="email" class="form-control waterRequired " style="background-image: none;"  id="email_id" placeholder="" name="email" value="${waterReconnection.email}"
                         pattern="^[A-Za-z0-9]+([._%+\-][A-Za-z0-9]+)*@[A-Za-z0-9]+([.\-][A-Za-z0-9]+)*\.[A-Za-z]{2,}$"   readonly required>
                            <div class="invalid-feedback">
                                Please Enter Valid Email Id.
                            </div>
                    </div>
                </div>



                <div class="col-md-3">
                    <div class="mb-3" style="margin-top:37px;">
                        <label for="" class="form-label"> Consumer Mobile No. (ग्राहकाचे मोबाईल क्र.)<span class="text-danger"
                            style="color: red;">*</span>
                        </label>
                        <input type="text" class="form-control waterRequired " style="background-image: none;" id="contact_no" placeholder="" name="mobileNo" value="${waterReconnection.mobileNo}"
                        pattern="[6-9]{1}[0-9]{9}"
                        maxlength="10" readonly required>
                     <div class="invalid-feedback">
						Please Enter Valid Mobile No.
					</div>
                    </div>
                </div>
                <div class="col-md-3" id="a2">
						<div class="mb-3 mt-3">
							<label for="" class="form-label lbleng">Consumer Address
								(ग्राहक पत्ता)<span class="text-danger" style="color: red;">*</span>
							</label>
							<textarea class="form-control waterRequired "
								style="background-image: none;" rows="2" id="consAddress" 
								name="consumerAddress" required readonly>
						${responseData.getData().get(0).getAddress()}</textarea>
							<div class="invalid-feedback">Please Enter Valid Consumer
								Address.</div>
						</div>
					</div>
					<div class="col-md-3">
				<div class="mb-3" style="margin-top:20px;">
					<label for="" class="form-label"> Alternate Mobile No. (पर्यायी मोबाईल क्र.)
					</label> <input type="text" class="form-control waterRequired "
						style="background-image: none;" id="contact_no"
						placeholder="" name="alterMobileNo"
						value=""
						pattern="[6-9]{1}[0-9]{9}" maxlength="10">
					<div class="invalid-feedback">Please Enter Valid Mobile No.</div>
				</div>
			</div>
					
               <!--  <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label lbleng">Consumer No.(ग्राहक क्र.) </label>

                        <input type="text" class="form-control waterRequired" style="background-image: none;" name="consumerNo" value="${waterReconnection.consumerNo}"
                        pattern="^\s*\S.*$"   maxlength="20">
							<div class="invalid-feedback">
						Please Enter Valid Consumer No.
					</div>
                    </div>
                </div> 
                

                

                <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label lbleng">Deposit Receipt No.(ठेव पावती क्र </label>

                        <input type="text" class="form-control waterRequired" style="background-image: none;"  name="depositReceiptNo" value="${waterReconnection.depositReceiptNo}"
                            >
						
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-4">
                        <label for="" class="form-label">Deposit Receipt Date (जमा पावतीची तारीख) </label>
                        <input type="date" class="form-control waterRequired" style="background-image: none;" id="" placeholder=" "maxlength="10"   value="${waterReconnection.depositReceiptDate}" name="depositReceiptDate">
                       
                    </div>

                </div>
                <div class="col-md-12">
				<div class="mb-3 mt-3 ">
					<label for="primary_full_address" class="form-label lbleng">Purpose
						Of Water Reconnection (पाणी पुन:जोडणी करण्याचा उद्देश)<span
						class="text-danger">*</span>
					</label>

					<textarea class="form-control waterRequired "
						style="background-image: none;" rows="2" id="" name="purpose"
					maxlength="255"	value="${waterReconnection.purpose}" required></textarea>
					<div class="invalid-feedback">Please Enter Valid Purpose Of
						Reconnection.</div>
				</div>
			</div>
            </div>-->
            				</div>
           <!--  <br>
            <div class="row align-items-center">

            <h6 style="background-color:#dce2e8; padding:10px;" class="  rounded-2"><strong> Applicant Details (अर्जदाराचे तपशील) </strong>
            </h6>
            <div class="row">
                <input type="hidden" name="_token" value="xyz">
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Title (शीर्षक) <span class="text-danger">*</span> 
                                                </label>

                        <select class="form-select waterRequired" style="background-image: none;"  name="title" required>
                            <option value="">-Select-</option>
                            <option value="Mr (श्री)">Mr (श्री)</option>
                            <option value="Mrs (सौ)">Mrs (सौ)</option>
                            <option value="Ms (कु)">Ms (कु)</option>
                        </select>
                        <div class="invalid-feedback">
                            Please Select Valid Title.
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng"> Name (नाव)<span class="text-danger" >*</span></label>
        
                        <input type="text" class="form-control waterRequired" style="background-image: none;"  id="first_name" placeholder="" name="firstName" 
                        pattern="[A-Za-z]+" maxlength="40" value="${waterReconnection.firstName}" onchange="Display(this.id)" required>
                        <div class="invalid-feedback">
                            Please Enter Valid First Name.
                        </div>
                    </div>
                </div>
        
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Father's Name (वडिलांचे नाव)</label>
        
                        <input type="text" class="form-control waterRequired" style="background-image: none;"  id="middle_name" placeholder="" name="middleName" 
                    maxlength="40"    pattern="[A-Za-z]+" value="${waterReconnection.middleName}" onchange="Display(this.id)">
                       
                            
                    </div>
                </div>
        
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Surname (आडनाव)<span class="text-danger" style="color: red;">*</span></label>
                        <input type="text" class="form-control waterRequired" style="background-image: none;"  name="lastName" id="last_name" maxlength="80" value="${waterReconnection.lastName}"  pattern="[A-Za-z]+" onchange="Display(this.id)" required>
                        <div class="invalid-feedback">
                            Please Enter Valid Last Name.
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label">Full Name (संपूर्ण नाव)</label>
            
                        <input type="text" class="form-control waterRequired" style="background-image: none;"  id="full_name" placeholder="" name="fullName" value="${waterReconnection.fullName}" readonly>
                    </div>
                </div>
        
        
        

        
                <script>
                    function Display(id) {
                                  $('#full_name').val( $('#first_name').val()+" "+ $('#middle_name').val()+" "+ $('#last_name').val())
                            }
                    </script>

                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Plot/Flat No. (प्लॉट/फ्लॅट क्र.)<span class="text-danger" >*</span></label>

                        <input type="text" class="form-control waterRequired"pattern="^\s*\S.*$" style="background-image: none;" id="plot_no" onchange="change(this.id)" placeholder="" name="plotNo" maxlength="40" value="${waterReconnection.plotNo}" required>
                        <div class="invalid-feedback">
                           Please Enter  Valid Plot No.
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Name of Building (इमारतीचे नाव)</label>

                        <input type="text" class="form-control waterRequired" style="background-image: none;" id="buildingName" onchange="change(this.id)" placeholder="" name="buildingName" maxlength="80"value="${waterReconnection.buildingName}">
                        <div class="invalid-feedback">
                            Please Enter Valid  Building Name.
                         </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Name of the Street (रस्त्याचे नाव)<span class="text-danger" >*</span></label>

                        <input type="text" class="form-control waterRequired"pattern="^\s*\S.*$" style="background-image: none;"  id="street_name" onchange="change(this.id)" placeholder="" name="streetName" value="${waterReconnection.streetName}"
                           maxlength=""80"" required>
                            <div class="invalid-feedback">
                                Please Enter Valid Street Name.
                             </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Name of the Area (क्षेत्राचे नाव)<span class="text-danger" >*</span></label>

                        <input type="text" class="form-control waterRequired"pattern="^\s*\S.*$"style="background-image: none;" id="areaName" placeholder="" name="areaName" onchange="change(this.id)" maxlength=""80"" value="${waterReconnection.areaName}" required>
                        <div class="invalid-feedback">
                            Please Enter  Valid Area Name.
                         </div>
                    </div>
                </div>



                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Nearby Landmark (जवळील लँडमार्क)</label>

                        <input type="text" class="form-control waterRequired" style="background-image: none;"  id="landmark" placeholder="" onchange="change(this.id)" name="landmark" maxlength="80" value="${waterReconnection.landmark}">
                    </div>
                </div>
               <div class="col-md-3">
                        <div class="mb-3 mt-3">
                            <label for="" class="form-label ">City Name (शहराचे नाव)<span class="text-danger"
                                    style="color: red;"">*</span></label>
                           
                            <input type=" text" class="form-control waterRequired" style="background-image: none;" id="city" placeholder="" name="applicantcity"
                                value="${waterReconnection.applicantcity}" onchange="change(this.id)" pattern="^\s*\S.*$"  required>
                                 <div class="invalid-feedback">
                                Please Enter Valid City Name.
                            </div>
                        </div>
                    </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label lbleng">Pin Code (पिन कोड)<span class="text-danger" >*</span></label>

                        <input type="text" class="form-control waterRequired" style="background-image: none;" pattern="^(?!0{6}$)\d{6}$" name="pincode" id="pin_code" value="${waterReconnection.pincode}"
                        maxlength="6" onchange="change(this.id)" required>
                        <div class="invalid-feedback">
                Please Enter Valid Pin Code.
            </div>
                    </div>
                </div>
				<div class="col-md-3">
                <div class="mb-3 mt-3">
                    <label for="" class="form-label"> Aadhaar No.(आधार क्र.)
                    </label>
                    <input type="text" class="form-control waterRequired " style="background-image: none;" id="aadhaarNumber1" placeholder="" name="aadhaarNo" value="${waterReconnection.aadhaarNo}"
                    pattern="(?!0{12}$)[0-9]{12}"
                     maxlength="12">
                     <div class="invalid-feedback">
                     Please Enter Valid Aadhaar No.
                 </div>
                </div>
            </div>
                <div class="col-md-3">
                    <div class="mb-3 mt-3">

                        <label for="email" class="form-label lbleng"> Email Id (ई - मेल आयडी)<span class="text-danger" >*</span> </label>
                        <input type="email" class="form-control waterRequired " style="background-image: none;"  id="email" placeholder="" name="email" value="${waterReconnection.email}"
                         pattern="[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}"    required>
                            <div class="invalid-feedback">
                                Please Enter Valid Email Id.
                            </div>
                    </div>
                </div>



                <div class="col-md-3">
                    <div class="mb-3 mt-3">
                        <label for="" class="form-label"> Mobile No. (मोबाईल क्र.)<span class="text-danger"
                            style="color: red;">*</span>
                        </label>
                        <input type="text" class="form-control waterRequired " style="background-image: none;" id="txtMobileNumber" placeholder="" name="mobileNo" value="${waterReconnection.mobileNo}"
                        pattern="[6-9]{1}[0-9]{9}"
                        maxlength="10" required>
                     <div class="invalid-feedback">
						Please Enter Valid Mobile No.
					</div>
                    </div>
                </div>
               <div class="col-md-12">
					<div class="mb-3 mt-3">
						<label for="" class="form-label ">Address For
							Correspondence (पत्रव्यवहारासाठी पत्ता)&nbsp;&nbsp;(Same as above
							(वरील
							प्रमाणे)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input
							type="radio" class="form-check-input" name="yes" id="yes"
							onclick="change(this.id)"> Yes
							(होय)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <input
							type="radio" class="form-check-input" name="yes" id="no"
							onclick="change(this.id)">No (नाही)&nbsp;)<span
							class="mand_error" style="color: red;"">*</span>
						</label>
						<textarea oninput="validateTextarea()" type=" text"
							maxlength="255" class="form-control"
							style="background-image: none;" id="Address" placeholder=""
							name="address" value="" rows="2" required></textarea>
						<div class="invalid-feedback" id="errorFeedback">Please
							Enter Valid Address.</div>
					</div>
				</div>
				<script>
                        function change()
                        {
                            var isOperated = $("#yes").prop('checked');
                            if(isOperated==true){
                            $("#myTextarea").attr("readonly", false);
                            $("#myTextarea").val($("#plot_no").val()+","+$("#buildingName").val()+","+$("#street_name").val()+","+$("#areaName").val()+","+$("#landmark").val()+","+$("#city").val()+","+$("#pin_code").val())
                             } else{
                            $("#myTextarea").val("")
                             }
                        }

                    </script>

	<script>
function change() {
    var isOperated = $("#yes").prop('checked');
    var addressParts = [];

    // Check each input field and add to the addressParts array if it has a value
    if ($("#plot_no").val()) {
        addressParts.push($("#plot_no").val());
    }

    if ($("#buildingName").val()) {
        addressParts.push($("#buildingName").val());
    }

    if ($("#street_name").val()) {
        addressParts.push($("#street_name").val());
    }

    if ($("#areaName").val()) {
        addressParts.push($("#areaName").val());
    }

    if ($("#landmark").val()) {
        addressParts.push($("#landmark").val());
    }

    if ($("#city").val()) {
        addressParts.push($("#city").val());
    }

    if ($("#pin_code").val()) {
        addressParts.push($("#pin_code").val());
    }

    // If "Yes" is selected, update the address textarea
    if (isOperated) {
        $("#Address").val(addressParts.join(','));
    } else {
        $("#Address").val("");
    }
}

function validateTextarea() {
    const textarea = document.getElementById('Address');
    const errorFeedback = document.getElementById('errorFeedback');
    const text = textarea.value;

    // Regular expression to check for leading spaces before the first letter
    const regex = /^\s*(\S)/;

    if (regex.test(text)) {
        textarea.classList.remove('is-invalid');
        errorFeedback.style.display = 'none';
    } else {
        textarea.classList.add('is-invalid');
        errorFeedback.style.display = 'block';
    }
}
</script>-->
           
          





            <div class="row">

                <h6 style="background-color:white; padding:5px;" class="mt-1 rounded-2"><strong> List of Documents (with
                    attachment) (दस्तऐवजांची यादी (सह संलग्नक))</strong></h6>
            <div class="alert alert-info mb-2 p-2 mb-4">
                <small><strong>Note: </strong> Upload below files only .pdf(Max upto 2
                    MB)(खाली फक्त .pdf फाइल अपलोड करा (कमाल २MB पर्यंत))</small>
            </div>
            <input type="hidden" name="filesPath" id="filesPath" />
            <div class="col-md-3">
                <div class="mb-3 mt-0">
                    <label for="" class="form-label"> Self-Attested Applicant's ID Proof
								(स्वयं-साक्षांकित अर्जदाराचा ओळखपत्र पुरावा)<span class="text-danger"
								style="color: red;">*</span>
                    </label>
                    <input type="file" class="form-control waterRequired" style="background-image: none;" name="applicantIdProof" id="city_survey" accept=".pdf"  required >
                    <div class="invalid-feedback">
                    File selected is either greater than 2Mb or not of type .pdf.
                </div>

                </div>
            </div>

            <div class="col-md-3">
                <div class="mb-3 mt-0">
                    <label for="" class="form-label">Copy Of Latest Paid Bill (नवीनतम देय बिलाची प्रत)<span class="text-danger"
                            style="color: red;">*</span></label>
                    <input type="file" class="form-control waterRequired" style="background-image: none;" name="currentBill" id="city_survey1" accept=".pdf" 
                        required>
                        <div class="invalid-feedback">
                    File selected is either greater than 2Mb or not of type .pdf.
                </div>
                </div>
            </div>

           <!--  <div class="col-md-3">
                <div class="mb-0 mt-0">
                    <label for="" class="form-label">Copy Of Demand Paid Receipt(डिमांड पेड पावतीची प्रत)
                        </label>
                    <input type="file" class="form-control waterRequired" style="background-image: none;" name="demandReceipt" id="city_survey2" accept=".pdf">
                    <div class="invalid-feedback">
                    File selected is either greater than 2Mb or not of type .pdf.
                </div>
                </div>
            </div>


                

                <div class="col-md-3">
                    <div class="mb-3 mt-0">
                        <label for="" class="form-label"> Copy Of Address/Ownership Proof (पत्त्याची प्रत/मालकीचा पुरावा)<span class="text-danger"
                            style="color: red;">*</span></label>
                        <input type="file" class="form-control waterRequired" style="background-image: none;" name="copyOfAddressFile" id="city_survey2" placeholder=""
                            accept=".pdf" required="true">
                            <div class="invalid-feedback">
                                File selected is either greater than 2Mb or not of type .pdf.
                            </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="mb-3 mt-0">

                        <label class="form-label lbleng">Any other Supporting document.
								(इतर कोणतेही सहाय्यक दस्तऐवज)</label>

                        <input type="file" class="form-control waterRequired " style="background-image: none;"  id="city_survey3" placeholder="" name="consumerSign" accept=".pdf">
                    	<div class="invalid-feedback">
                            File selected is either greater than 2Mb or not of type .pdf.
                        </div>
                    </div>

                </div>-->
                <div class="col-md-12">
                    <div class="mb-5 mt-4">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="check11" name="declaration"
                                value="something" required>

                            <label class="form-check-label ms-3 lbleng" style="margin-top: 0px;">
                                <strong>Declaration (घोषणा) <span class="text-danger"
                                    style="color: red;">*</span>:- </strong>The
                                above mentioned information is true to the best of my knowledge and belief.(वर नमूद केलेली माहिती माझ्या माहितीनुसार आणि विश्वासानुसार खरी आहे).
                            </label>
                            <div class="invalid-feedback">
                                Please check the declaration.
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-12 text-start mb-5">
                    <div class="text-center">
                        <button type="button" class="btn btn-danger btn_sm printMe">
                            View and Print
                        </button>
                        <button class="btn btn-success btn_sm" type="submit" id="submit">Submit</button>
                        
                    </div>
                </div>
            </div>
        </div>
    </form>
    </body>
<script>
$(window).on('load', function(){
    
    
    $('#myModal').modal('show');
    
    $('#myModal .modal-footer .btn').on('click', function(e) {
        console.log('button pressed');              
        // just as an example...
        $('#myModal').modal('hide');                
        // dismiss the dialog
    });
})

</script>
<div id="myModal" class="modal fade">

            <div class="modal-dialog">

                <div class="modal-content">

                    <div class="modal-header">

                        <h6><strong>Note(नोंद): </strong> Upload below files in .pdf...Max upto 2 MB(खालील फाइल .pdf मध्ये अपलोड करा..कमाल २ MB पर्यंत)</h6>

                    </div>

                    <!-- dialog body -->

                    <div class="modal-body" style="color:green">



                       <p style="color:red">

                         <strong>List of document to be attached :</strong>   

                        </p>

                        <ul style="color:rgb(3, 125, 76)">



                            <li>1.Self-Attested Applicant's ID Proof
								(स्वयं-साक्षांकित अर्जदाराचा ओळखपत्र पुरावा)<span class="text-danger"
								style="color: red;">*</span></li>
								  <li>2.Copy Of Latest Paid Bill (नवीनतम देय बिलाची प्रत)<span class="text-danger"  style="color: red;">*</span> </li>
                           
                           
                        </ul>

                    </div>

                    <!-- dialog buttons -->

                    <div class="modal-footer"><button type="button" class="btn btn-primary">OK</button></div>

                </div>

            </div>

        </div>
<script type="text/javascript">
$('.printMe').on('click', function () {

    window.print();
});
</script>

    <script>
    $.ajaxSetup({
        beforeSend: function () {
            $("#overlay").fadeIn();
            $('body').css({
                'cursor': 'progress'
            });

        },
        complete: function () {
            $("#overlay").fadeOut();
            $('body').css({
                'cursor': 'default'
            });
        }
    });


</script>
  <script type="text/javascript">
 
    
   $(document).ready(function () {
         var isUploadInProgress = false;
       $("#submit").click(function (event) {
    	 
           $("form:first").addClass("needs-validation");
           $("form:first").attr("novalidate", "");
           
           const forms = document.querySelectorAll('.needs-validation');
           
           Array.from(forms).forEach(form => {
               form.addEventListener('submit', event => {
                   var isFormValid = true;
                   
                   form.querySelectorAll('input[type="file"]').forEach(fileInput => {
                       if (fileInput.files.length > 0) {
                           var name = fileInput.files[0].name;
                           if (!(name.endsWith('.pdf'))) {
                               isFormValid = false;
                               fileInput.classList.remove('is-valid');
                               fileInput.classList.add('is-invalid');
                           } else if (fileInput.files[0].size >= 2000000) {
                               isFormValid = false;
                               fileInput.classList.remove('is-valid');
                               fileInput.classList.add('is-invalid');
                           } else {
                               fileInput.classList.remove('is-invalid');
                               fileInput.classList.add('is-valid');
                           }
                       }
                   });
                   
                   if (!form.checkValidity() || !isFormValid) {
                       event.preventDefault();
                       event.stopPropagation();
                   } else {
                      if (isUploadInProgress) {
                       return false;
                        }
                      isUploadInProgress = true;
                      upload(function(status) {
                      
                          if (status === true || status === 'true') {
                              $("#submit").attr("disabled", true);
                              onPageSubmit('<c:out value="${contextRoot}"/>/rtsapplication/saveWaterReconnection.do');
                          } 
                          
                          isUploadInProgress = false; 
                      });
                      
                   }
                   
                   form.classList.add('was-validated');
               }, false);
           });
      
    });       
       $('input[type="file"],input,select,textarea').on('focusout', function () {
           var isFileAllowed = true;
           if(this.getAttribute("type")=== 'file'){
           var name = this.files[0].name;
           
           if ((this.files[0].size < 2000000) && !(name.endsWith('.pdf'))) {
               isFileAllowed = false;
           }
           }
           
           if (this.checkValidity() && isFileAllowed) {
               this.classList.remove('is-invalid');
               this.classList.add('is-valid');
           } else {
               this.classList.remove('is-valid');
               this.classList.add('is-invalid');
           }
       });
   });
   
       function upload(callback) {
           console.log("@@upoading@@");
           var url = window.location.href;
           var basePath = '${pageContext.getAttribute("UPLOAD_PATH")}';
           var filesPath = "";
           var data = new FormData();
           
    data.append('idProof1', $("#city_survey").get(0).files[0]);
	data.append('idProof2', $("#city_survey1").get(0).files[0]);
	//data.append('idProof3', $("#city_survey2").get(0).files[0]);
	//data.append('idProof4', $("#city_survey3").get(0).files[0]);
	//data.append('idProof5', $("#city_survey4").get(0).files[0]);

           var isFileSelected = false
           const id = Math.floor(Math.random() * 9000) + 1000;
           var array_element = "";
           var file = $('input[type="file"]');
           for (var i = 0; i < file.length; i++) {
                  var array_element = file[i];
                  var element = array_element.value.split("\\");
                  var a = element[element.length-1];
                  const splitName = a.split(".pdf")[0].replaceAll(/[^a-zA-Z0-9]/g, ""); 
                  const value = splitName + ".pdf";
                   if(a==='' || a===undefined){
                      filesPath += "null" + ",";
                       isFileSelected = false;
               } else {
                   filesPath = filesPath + basePath + "waterreconnection/" + id + value + ","
                   isFileSelected = true;
               }
           }
          $.ajax({
            url: "<c:out value='${contextRoot}'/>/rtsapplication/uploadWaterReconnection.do?id="+id,
               type: 'POST',
               data: data,
               cache: false,
               dataType: 'json',
               processData: false,
               contentType: false,
               async: false, // Set to synchronous
               success: function(data) {
                   var status = data.status;
                   if (callback && typeof callback === 'function' && status==true) {
                       callback(status);
                   }else if (status === false) {
                       alert("Something Went Wrong!!");
                   }
               },
               error: function(jqXHR, textStatus, errorThrown) {
                   console.error("AJAX Error:", textStatus, errorThrown);
                   if (callback && typeof callback === 'function') {
                       callback('error');
                       alert("AJAX Error:"+textStatus+errorThrown);
                   }
               }
           });

           var a = filesPath.substring(0, filesPath.lastIndexOf(","));
           filesPath = filesPath.replace(/\s/g, "");
           $("#filesPath").val(filesPath);
           console.log(filesPath);

       }
     

   </script>
   
    
    
    
    
    
    