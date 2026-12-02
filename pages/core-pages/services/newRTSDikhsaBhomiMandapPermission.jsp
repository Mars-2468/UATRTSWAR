<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:directive.include file="/pages/common/include.jsp" />
<jsp:directive.include
	file="/pages/core-pages/nmc_user/dashboard/header.jsp" />
<jsp:directive.page import="com.mars.common.utils.Constants" />
<jsp:directive.page import="com.mars.common.utils.CommonUtils" />
		<jsp:directive.page import="com.mars.rti.utils.CoreConstants" />



<head>
<title>Nagpur Municipal Corporation</title>
<meta charset="utf-8">

<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="csrf-token"
	content="L1tBXJBCG7Qg3zc8hd8zkv3US8Yq8R7ihDGuzHIc" />
<script src="https://code.jquery.com/jquery-3.6.3.min.js"
	integrity="sha256-pvPw+upLPUjgMXY0G+8O0xUf+/Im1MZjXxxgOcBQBXU="
	crossorigin="anonymous"></script>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
	crossorigin="anonymous"></script>
<!-- CSS only -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
<script src="jquery-3.6.1.min.js"></script>
<!-- JavaScript Bundle with Popper -->
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
	crossorigin="anonymous"></script>
<script src="Vjdog.js"></script>
<script src="https://code.jquery.com/jquery-3.6.1.js"></script>
<script type="text/javascript"
	src="<c:out value=" ${contextRoot}" />/scripts/jquery/jquery.ajaxfileupload.js"></script>
<link rel="stylesheet"
	href="<c:out value='${contextRoot}'/>/pages/core-pages/nmc_user/css/bootstrap.min.css">
<link rel="stylesheet" type="text/css"
	href="<c:out value='${contextRoot}'/>/pages/core-pages/nmc_user/css/style2.css" />
<script
	src="https://cdn.jsdelivr.net/npm/jquery-validation@1.19.5/dist/jquery.validate.js"></script>
<%
	pageContext.setAttribute("DATE_FORMAT", Constants.DATE_FORMAT);
	pageContext.setAttribute("SESSION_TOKEN_KEY", Constants.SESSION_TOKEN_KEY);
	pageContext.setAttribute("STATUS_NO_LABEL", Constants.STATUS_NO_LABEL);
	pageContext.setAttribute("STATUS_YES_LABEL", Constants.STATUS_YES_LABEL);
	pageContext.setAttribute("STATUS_NO", Constants.STATUS_NO);
	pageContext.setAttribute("STATUS_YES", Constants.STATUS_YES);
	pageContext.setAttribute("UPLOAD_PATH", CoreConstants.UPLOAD_PATH);

	///pageContext.setAttribute("statusList", CommonUtils.getStatus());
		String urls="/RTSservices/pages/core-pages/nmc_user/";

%>


<style>
label {
	font-weight: 600;
}

h3 {
	font-weight: 500;
}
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

<style>
.class{
margin-top:-50px;
}
        /* Style for the header */
        .header {
        
       height:100px;
       width:100px;
            text-align: center; /* Center-align the content within the header */
            background-color: #f0e6e6; /* Background color for the header */
            color: #fff; /* Text color for the header */
            padding: 20px 0; /* Add some padding to the header */
        }

        /* Style for the centered image */
        .centered-image {
            display: block; /* Make the image a block element to center it */
            margin: 0 auto; /* Center the image horizontally */
            max-width: 100%; /* Ensure the image doesn't exceed its container's width */
        }
    </style>

</script>

<script src="https://code.jquery.com/jquery-3.6.3.min.js"
	integrity="sha256-pvPw+upLPUjgMXY0G+8O0xUf+/Im1MZjXxxgOcBQBXU="
	crossorigin="anonymous"></script>

</head>

<body>
	<form>
		<div class="container-fluid mt-2" style="width: 180vh; height: 100%;">

			<div class="printable">
					<h3 class="text-center">	<div class="class"><img src="<%=urls%>img/deekshabhoomi.jpg"></div>Application Form for Diksha Bhumi Mandap Permission (दीक्षा भूमी मंडप परवानगीसाठी अर्ज)</h3>
			</div>
			<h6 style="background-color: #dce2e8; padding: 10px;"
				class="rounded-2">
				<strong> Applicant Details (अर्जदाराचे तपशील) </strong>
			</h6>
			<div class="row">
				<input type="hidden" name="_token" value="xyz">
				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label style="background-image:none;" lbleng">Title
							(अर्जदाराचे शीर्षक)<span class="text-danger">*</span>
						</label> <select class="form-select" name="title"
							style="background-image: none;" required>
							<option value="">-Select-</option>
							<option value="Mr (श्री)">Mr (श्री)</option>
							<option value="Mrs (सौ)">Mrs (सौ)</option>
							<option value="Ms (कु)">Ms (कु)</option>
						</select>
						<div class="invalid-feedback">Please Select Title.</div>
					</div>
				</div>

				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label lbleng">Name (नाव)<span class="text-danger">*</span>
						</label> <input type="text" class="form-control" id="first_name"
							style="background-image: none;" placeholder="" name="firstName"
							value="" pattern="[A-Za-z]+" onchange="Display(this.id)" maxlength="40" required>
						<div class="invalid-feedback">Please Enter Valid First Name.
						</div>
					</div>
				</div>

				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label lbleng">Father's Name (वडिलांचे नाव)</label> <input type="text" class="form-control" id="middle_name"
							style="background-image: none;" placeholder="" name="middleName"
							value="" pattern="[A-Za-z]+" onchange="Display(this.id)">


					</div>
				</div>

				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label lbleng">Surname (आडनाव)<span
							class="text-danger" style="color: red;">*</span></label> <input
							type="text" class="form-control" style="background-image: none;"
							name="lastName" id="last_name" value="" maxlength="80" pattern="[A-Za-z]+"
							onchange="Display(this.id)" required>
						<div class="invalid-feedback">Please Enter Valid Last Name.
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label">Full Name (पूर्ण नाव)</label> <input
							type="text" class="form-control" id="full_name"
							style="background-image: none;" placeholder="" name="fullName"
							value="" readonly>
					</div>
				</div>

				<script>
                    function Display(id) {
                        $('#full_name').val($('#first_name').val() + " " + $('#middle_name').val() + " " + $('#last_name').val())
                    }
                </script>


				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label lbleng">Pin Code (पिन कोड)<span
							class="text-danger">*</span></label> <input type="text"
							class="form-control" pattern="[0-9]{6}"
							style="background-image: none;" name="pinCode" value=""
							maxlength="6" required>
						<div class="invalid-feedback">Please Enter Valid Pin Code.</div>

					</div>
				</div>
				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label"> Aadhaar No.(आधार क्र.) </label>
						<input type="text" class="form-control " id="aadhaarNumber1"
							style="background-image: none;" placeholder="" name="aadharNo"
							value="" pattern="[0-9]{12}" maxlength="12">

					</div>
				</div>
				<div class="col-md-3">
					<div class="mb-3 mt-3">

						<label for="email" class="form-label lbleng"> Email Id
							(ईमेल आयडी ) <span class="text-danger">*</span>
						</label> <input type="email" class="form-control "
							style="background-image: none;" name="email" pattern="^[A-Za-z0-9]+([._%+\-][A-Za-z0-9]+)*@[A-Za-z0-9]+([.\-][A-Za-z0-9]+)*\.[A-Za-z]{2,}$" value="" required>
						<div class="invalid-feedback">Please Enter Valid Email Id.</div>
					</div>
				</div>


				<div class="col-md-3">
					<div class="mb-3 mt-3">
						<label for="" class="form-label"> Mobile No.(मोबाईल क्र.)<span
							class="text-danger" style="color: red;">*</span>
						</label> <input type="text" class="form-control " id="txtMobileNumber"
							style="background-image: none;" placeholder="" name="mobileNo"
							value="" pattern="[6-9]{1}[0-9]{9}" maxlength="10" required>
						<div class="invalid-feedback">Please Enter Valid Mobile No.
						</div>
					</div>
				</div>
				<div class="col-md-12">
					<div class="mb-3 mt-3 ">
						<label for="primary_full_address" class="form-label lbleng">Address
							For Correspondence (पत्रव्यवहारासाठी पत्ता)<span
							class="text-danger">*</span>
						</label>

						<textarea class="form-control " rows="2" id="Address"
							style="background-image: none;" name="address" oninput="validateTextarea()" maxlength="80" required></textarea>
						<div class="invalid-feedback" id="errorFeedback">Please Enter Valid Address.</div>

					</div>
				</div>
				      <script>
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
</script>

			</div>
			<br>











			<h6 style="background-color: #dce2e8; padding: 10px;"
				class="rounded-2">
				<strong>Pavilion/Event Details (मंडप/कार्यक्रमाचे तपशील)</strong>
			</h6>
			<div class="row">

				<div class="col-md-3">
					<div class="mb-3" style="margin-top: 30px;">
						<label for="" class="form-label lbleng">Zone No. (झोन
							क्र.)<span class="text-danger" style="color: red;">*</span>
						</label> <select class="form-select " style="background-image: none;"
							id="main-dropdown" name="zoneNo" required>
							<option value="" selected="">-Select Zone-</option>
	<option value="1">Zone No.1 - Laxmi Nagar (लक्ष्मी नगर)</option>
	<option value="2">Zone No.2 - Dharmpeth (धरमपेठ)</option>
	<option value="3">Zone No.3 - Hanuman Nagar (हनुमान नगर)</option>
	<option value="4">Zone No.4 - Dhantoli (धंतोली)</option>
	<option value="5">Zone No.5 - Nehru Nagar (नेहरू नगर)</option>
	<option value="6">Zone No.6 - Gandhibag (गांधीबाग)</option>
	<option value="7">Zone No.7 - Satranjipura (सतरंजीपुरा)</option>
	<option value="8">Zone No.8 - Lakadganj (लकडगंज)</option>
	<option value="9">Zone No.9 - Aashi Nagar (आशी नगर)</option>
	<option value="10">Zone No.10 - Mangalwari (मंगळवारी)</option>
						</select>


						<div class="invalid-feedback">Please Enter Valid Zone No.</div>
					</div>
				</div>


				<div class="col-md-3 hospital_row" id="hos">
					<div class="mb-3" style="margin-top: 30px;">
						<label for="" class="form-label"> Ward No. (प्रभाग क्र.) <span
							class="text-danger" style="color: red;">*</span></label> <select
							class="form-select" style="background-image: none;"
							id="dependent-dropdown" name="wardNo" disabled required>

							<option value="" selected="">-Select Ward-</option>
							<option value="Ward No. 16">Ward No. 16</option>
							<option value="Ward No. 36">Ward No. 36</option>
							<option value="Ward No. 37">Ward No. 37</option>
							<option value="Ward No. 38">Ward No. 38</option>


							<option value="Ward No. 12">Ward No. 12</option>
							<option value="Ward No. 13">Ward No. 13</option>
							<option value="Ward No. 14">Ward No. 14</option>
							<option value="Ward No. 15">Ward No. 15</option>


							<option value="Ward No. 29">Ward No. 29</option>
							<option value="Ward No. 31">Ward No. 31</option>
							<option value="Ward No. 32">Ward No. 32</option>
							<option value="Ward No. 34">Ward No. 34</option>


							<option value="Ward No. 17">Ward No. 17</option>
							<option value="Ward No. 33">Ward No. 33</option>
							<option value="Ward No. 35">Ward No. 35</option>

							<option value="Ward No. 26">Ward No. 26</option>
							<option value="Ward No. 27">Ward No. 27</option>
							<option value="Ward No. 28">Ward No. 28</option>
							<option value="Ward No. 30">Ward No. 30</option>


							<option value="Ward No. 8">Ward No. 8</option>
							<option value="Ward No. 18">Ward No. 18</option>
							<option value="Ward No. 19">Ward No. 19</option>
							<option value="Ward No. 22">Ward No. 22</option>


							<option value="Ward No. 5">Ward No. 5</option>
							<option value="Ward No. 20">Ward No. 20</option>
							<option value="Ward No. 21">Ward No. 21</option>

							<option value="Ward No. 4">Ward No. 4</option>
							<option value="Ward No. 23">Ward No. 23</option>
							<option value="Ward No. 24">Ward No. 24</option>
							<option value="Ward No. 25">Ward No. 25</option>


							<option value="Ward No. 2">Ward No. 2</option>
							<option value="Ward No. 3">Ward No. 3</option>
							<option value="Ward No. 6">Ward No. 6</option>
							<option value="Ward No. 7">Ward No. 7</option>


							<option value="Ward No. 1">Ward No. 1</option>
							<option value="Ward No. 9">Ward No. 9</option>
							<option value="Ward No. 10">Ward No. 10</option>
							<option value="Ward No. 11">Ward No. 11</option>


						</select>
						<div class="invalid-feedback">Please Enter Valid Ward No.</div>
					</div>

				</div>
<script>
        $('#main-dropdown').on('change', function () {
            document.getElementById("dependent-dropdown").removeAttribute('disabled');

            var selectedValue = $('#main-dropdown').val();

            var options = [];

            if (selectedValue === '1') {
                options = ['-Select Ward-', 'Ward No. 16', 'Ward No. 36', 'Ward No. 37', 'Ward No. 38'];
            } else if (selectedValue === '2') {
                options = ['-Select Ward-', 'Ward No. 12', 'Ward No. 13', 'Ward No. 14', 'Ward No. 15'];
            } else if (selectedValue === '3') {
                options = ['-Select Ward-', 'Ward No. 29', 'Ward No. 31', 'Ward No. 32', 'Ward No. 34'];
            } else if (selectedValue === '4') {
                options = ['-Select Ward-', 'Ward No. 17', 'Ward No. 33', 'Ward No. 35'];
            } else if (selectedValue === '5') {
                options = ['-Select Ward-', 'Ward No. 26', 'Ward No. 27', 'Ward No. 28', 'Ward No. 30'];
            } else if (selectedValue === '6') {
                options = ['-Select Ward-', 'Ward No. 8', 'Ward No. 18', 'Ward No. 19', 'Ward No. 22'];
            } else if (selectedValue === '7') {
                options = ['-Select Ward-', 'Ward No. 5', 'Ward No. 20', 'Ward No. 21'];
            } else if (selectedValue === '8') {
                options = ['-Select Ward-', 'Ward No. 4', 'Ward No. 23', 'Ward No. 24', 'Ward No. 25'];
            } else if (selectedValue === '9') {
                options = ['-Select Ward-', 'Ward No. 2', 'Ward No. 3', 'Ward No. 6', 'Ward No. 7'];
            } else if (selectedValue === '10') {
                options = ['-Select Ward-', 'Ward No. 1', 'Ward No. 9', 'Ward No. 10', 'Ward No. 11'];
            } else if (selectedValue === 'select-zone') {
                options = ['select-ward'];
            }
            $('#dependent-dropdown').empty();
            for (var i = 0; i < options.length; i++) {
                $('#dependent-dropdown').append('<option value="' + (options[i] === '-Select Ward-' ? '' : options[i]) + '">' + options[i] + '</option>');
            }
        });
    </script>
				<div class="col-md-3">
					<div class="mb-3" style="margin-top: 30px;">
						<label for="" class="form-label lbleng purposes">Purpose
							(उद्देश)<span class="text-danger" style="color: red;">*</span>
						</label> <select class="form-select" style="background-image: none;"
							id="iFunctio" onchange="exh(this.id)" name="purpose" required>
							<option value="" selected="">-Select-</option>
								<option value="Diksha Bhumi Mandap Permission (दीक्षा भूमी मंडप परवानगीसाठी)">Diksha Bhumi Mandap Permission (दीक्षा भूमी मंडप परवानगीसाठी)</option>
							<option value="Weddings and Receptions (विवाहसोहळा आणि रिसेप्शन)">Weddings
								and Receptions (विवाहसोहळा आणि रिसेप्शन)</option>
							<option value="Exhibitions (प्रदर्शने)">Exhibitions
								(प्रदर्शने)</option>
							<option
								value="Circus,Experimental performances & Other purposes (सर्कस, प्रायोगिक कामगिरी आणि इतर हेतू)">Circus,Experimental
								performances & Other purposes (सर्कस, प्रायोगिक कामगिरी आणि इतर
								हेतू)</option>
							<option
								value="Religious & Cultural events (धार्मिक आणि सांस्कृतिक कार्यक्रम)">Religious
								& Cultural events (धार्मिक आणि सांस्कृतिक कार्यक्रम)</option>
						</select>
						<div class="invalid-feedback">Please Select Purpose.</div>
					</div>
				</div>

				

<script>

$(document).ready(function() {
    $("#exhibitions").hide();

    $("#iFunctio").change(function() {
        if ($(this).val() === "Exhibitions (प्रदर्शने)") {
            $("#exhibitions").show();
            $("#Charitable").prop("required",true);
            $("#Commercial").prop("required",true);
            $("#Government").prop("required",true);

        } else {
            $("#exhibitions").hide();
            $("#Charitable").prop("required",false);
            $("#Commercial").prop("required",false);
            $("#Government").prop("required",false);
        }
    });
});

</script>
				<div class="col-md-3">
					<div class="mb-3 mt-1">
						<label for="" class="form-label">Date of Event/Program
							(कार्यक्रम/कार्यक्रमाची तारीख)<span class="text-danger"
							style="color: red;">*</span>
						</label> <input type="date" class="form-control"
							style="background-image: none;" id="" placeholder=""
							name="eventDate" value="" required>
						<div class="invalid-feedback">Please Enter Valid Date of
							Event.</div>
					</div>
				</div>

				<div class="col-md-6" id="exhibitions">
					<div class="mb-2 mt-2">
						<label for="" class="form-label ">Exhibitions (प्रदर्शने)<span
							class="mand_error" style="color: red;">*</span></label>

						<div class="d-flex mt-2 border rounded  p-2">
							<div class="form-check ms-3 mt-4">
								<input type="radio" class="form-check-input" id="Commercial"
									 name="exhibitions" value="1" required>Commercial/Industrial
								(व्यावसायिक/औद्योगिक)

							</div>

							<div class="form-check ms-3 mt-4">
								<input type="radio" class="form-check-input" id="Charitable"
									 name="exhibitions" value="2" required>Charitable
								Institutions (सेवाभावी संस्था)

							</div>

							<div class="form-check ms-3 mt-4">
								<input type="radio" class="form-check-input" id="Government"
									 name="exhibitions" value="3" required>Government/
								Semi-Government Institutions & Corporations (सरकारी/निमशासकीय
								संस्था आणि महामंडळे) <label class="form-check-label"
									for="radio1"></label>
								<div class="invalid-feedback ">Please Select Exhibitions.
								</div>
							</div>
						</div>
					</div>
					<label id="pob-error" class="error" for="pob"></label>
				</div>



				<div class="col-md-6">

					<div class="mb-2 mt-3">
						<label for="" class="form-label "> Duration of Pavilion
							(मंडपचा कालावधी)<span class="text-danger" style="color: red;"">*</span>
						</label>
						<div class=" d-flex border rounded " style="height: 95px;">
							<div class="col-md-5 ms-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label ">From Date (या
										तारखेपासून)<span class="text-danger" style="color: red;">*</span>
									</label> <input type="date" class="form-control" id=""
										style="background-image: none;" placeholder=""
										name="pavilionStartDate" value="" required>
									<div class="invalid-feedback">Please Enter Valid From
										Date.</div>
								</div>
							</div>
							<div class="col-md-5" style="margin-left: 38px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label ">To Date (या
										तारीखेपर्यंत)<span class="text-danger" style="color: red;">*</span>
									</label> <input type="date" class="form-control" id=""
										style="background-image: none;" placeholder=""
										name="pavilionEndDate" value="" required>
									<div class="invalid-feedback">Please Enter Valid To Date.
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>

<div class="col-md-3">
					<div class="mb-3 mt-0">
						<label for="" class="form-label lbleng">The total number of devotees who can be present in the mandap at a time(
एकावेळी मंडपात उपस्थित राहू शकणार्‍या एकूण भाविकांची संख्या)<span class="text-danger" style="color: red;">*</span></label> <input type="number"
							class="form-control" 
							style="background-image: none;" name="noOfDevotes" value=""
							maxlength="6" required>
							<div class="invalid-feedback">Please Enter Valid Data.
						</div>

					</div>
				</div>
				


	
				
				<div class="col-md-12">
					<div class="mb-3 mt-3">
						<label for="" class="form-label">Reason for Pavilion
							(मंडप उभारण्याचे कारण))<span class="text-danger" style="color: red;">*</span>
						</label>
						<textarea class="form-control " rows="2" id="Address1"
							name="reasonForCertificate"  oninput="validateTextarea1()"style="background-image: none;"
							required></textarea>
						<div class="invalid-feedback" id="errorFeedback1">Please Enter Valid Reason for
							Pavilion.</div>
					</div>
									      <script>
function validateTextarea1() {
  const textareareason = document.getElementById('Address1');
  const errorFeedbackreason = document.getElementById('errorFeedback1');
  const textreason = textareareason.value;

  // Regular expression to check for leading spaces before the first letter
  const regex = /^\s*(\S)/;

  if (regex.test(textreason)) {
	  textareareason.classList.remove('is-invalid');
	  errorFeedbackreason.style.display = 'none';
  } else {
	 textareareason.classList.add('is-invalid');
	 errorFeedbackreason.style.display = 'block';
  }
}
</script>
				</div>
				<div class="col-md-5">

					<div class="mb-2 mt-3">
						<label for="" class="form-label ">Area/Size of Pavilion
							(मंडपचे क्षेत्रफळ/आकार)<span class="text-danger"
							style="color: red;"">*</span>
						</label>
						<div class=" d-flex border rounded " style="height: 95px;">

							<div class="col-md-5 ms-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Length (लांबी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number" min="0" class="form-control" id="length"
										style="background-image: none;" placeholder="sq.mtr"
										name="pavilionLength" rows="4"
										 required></input>
									<div class="invalid-feedback">Please Enter Valid Length.
									</div>
								</div>
							</div>

							<div class="col-md-5" style="margin-left: 38px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Breadth (रुंदी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number"  min="0" class="form-control" id="breadth"
										style="background-image: none;" placeholder="sq.mtr"
										name="pavilionBreadth" rows="4"
										 required></input>
									<div class="invalid-feedback">Please Enter Valid Breadth.
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>


<script>
$(document).ready(function() {
    $("#length, #breadth").on("input", function() {
        var length = parseFloat($("#length").val()) || 0;
        var breadth = parseFloat($("#breadth").val()) || 0;

        var totalSize = (length * breadth);
        $("#totalSize").val(totalSize.toFixed(2) + " sq.mtr");
        $("#Fees").val(totalSize*5);
    });
});
</script>


				<!--<div class="col-md-6">
					<div class="mb-2 mt-3">
						<label for="" class="form-label ">Fees Details (फी तपशील)<span
							class="text-danger" style="color: red;"">*</span></label>
						<div class=" d-flex border rounded " style="height: 95px;">

							<div class="col-md-5 ms-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Total Size (एकूण आकार)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="totalSize"
										style="background-image: none;" placeholder="sq.mtr"
										name="totalSize" rows="4" 
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Size.</div>
								</div>
							</div>

							<div class="col-md-5" style="margin-left: 38px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Fees Applicable(शुल्क
										लागू)<span class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="Fees"
										style="background-image: none;" placeholder="" name="fees"
										rows="4" oninput="totalFees(this.form)" required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Fees.</div>
								</div>
							</div>
						</div>
					</div>
				</div>-->


<div class="col-md-11">

					<div class="mb-2 mt-3">
						<label for="" class="form-label ">Entry Gate Size (प्रवेशद्वार आकार)<span class="text-danger"
							style="color: red;"">*</span>
						</label>
						<div class=" d-flex border rounded " style="height: 95px;">

							<div class="col-md-3 ms-1">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Length (लांबी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number" min="0" class="form-control" id="gateLength"
										style="background-image: none;" placeholder="ft."
										name="gateLength" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter Valid Length.
									</div>
								</div>
							</div>

						<div class="col-md-3 ms-1">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Breadth (रुंदी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number"  min="0" class="form-control" id="gateBreadth"
										style="background-image: none;" placeholder="ft."
										name="gateBreadth" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter Valid Breadth.
									</div>
								</div>
							</div>
						<div class="col-md-3" style="margin-right: 25px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Total Size (एकूण आकार)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="gatetotalSize"
										style="background-image: none;" placeholder="ft."
										name="gatetotalSize" rows="4" 
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Size.</div>
								</div>
							</div>
							
							<!--<div class="col-md-3" style="margin-left: -29px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Entry gate fees (प्रवेश द्वाराचे शुल्क)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="gatefees"
										style="background-image: none;" placeholder=""
										name="gatefees" rows="4" 
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Gate Fees.</div>
								</div>
							</div>-->
						</div>
					</div>
				</div>
				
				<script>
				$(document).ready(function() {
    $("#gateLength, #gateBreadth").on("input", function() {
        var length = parseFloat($("#gateLength").val()) || 0;
        var breadth = parseFloat($("#gateBreadth").val()) || 0;

        var totalSize = length * breadth;
        $("#gatetotalSize").val(totalSize.toFixed(2) + " ft");
    });
    
				});
				
				
				$(document).ready(function() {
				    // Add an event listener to trigger the calculation when input values change
				    $("#gateLength, #gateBreadth").on("input", function() {
				        // Get the values of gate length and breadth from input fields
				        var gateLengthInput = $("#gateLength");
				        var gateBreadthInput = $("#gateBreadth");

				        // Parse the input values as numbers
				        var gateLength = parseFloat(gateLengthInput.val());
				        var gateBreadth = parseFloat(gateBreadthInput.val());

				        // Calculate the gate total size
				        var gateTotalSize = gateLength * gateBreadth;

				        // Calculate the fee directly based on gate total size
				        var fee = (gateTotalSize <= 9) ? 250 : 500;

				        // Set the calculated fee as the value of the hidden input field
				        var gateFeesInput = $("#gatefees");
				        gateFeesInput.val(fee);
				    });
				});


</script>




		
		 <table class="table table-grid" id="fireSafetyTable">
      <tbody>
       
        
        <!-- Repeat the following code for each question -->
        
        <tr>
          <td>
            <span class="me-3">1) Will the cloth, mat, wood, bamboo, wooden poles used in the tent be made fireproof?</span><br>
            <span class="me-3">मंडपासाठी वापरण्यात येणारे साहित्य कापड, चटई ,लाकूड, बांबू ,लाकडी खांब हे आग प्रतिरोधक आहेत  काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="fireproof" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="fireproof" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
        <!-- Repeat the above code for other questions -->
        
                <tr>
          <td>
 <span class="me-3">2) Is there a minimum 9 meter wide path for fire fighting vehicles to reach the pavilion?</span><br>
          <span class="me-3">मंडपात पोहचण्यास अग्निशमन वाहनाकरिता किमान ९ मीटर रुंदीचा मार्ग उपलब्ध आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="vehicle" id="idolHeightYes" value="yes" required>
              <label class="form-check-label" for="idolHeightYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="vehicle" id="idolHeightNo" value="no">
              <label class="form-check-label" for="idolHeightNo">No</label>
            </div>
          </td>
        </tr>
        
        <!-- Repeat the following code for each question -->
        
        <tr>
          <td>
   <span class="me-3">3) Will there be at least 4.50 meters free space around the mandap so that the fire does not spread in the surrounding buildings?</span><br>
          <span class="me-3">आसपासच्या इमारती मध्ये आग पसरणार नाही याकरिता मंडपाच्या भोवताल किमान ४.५० मीटर मोकळी जागा आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="building" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="building" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
<!----------------------------->

      <tr>
          <td>
   <span class="me-3">4) Is there 3 meter wide gates/ways/doors available in opposite directions for safe evacuation of citizens in case of emergency?</span><br>
          <span class="me-3">आपत्कालीन परिस्थितीत नागरिकांना सुरक्षित बाहेर काढण्याकरिता परस्पर विरुद्ध दिशेला ३ मीटर रुंदीचे गेट/मार्ग/दरवाजे उपलब्ध आहेत काय ? </span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="evacuation" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="evacuation" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
          <tr>
          <td>
 <span class="me-3">5) Will the members of committee be trained for First-aid,  fire fighting equipment and safe evacuation of people in emergency situations?</span><br>
          <span class="me-3">समितीच्या सदस्यांना प्रथमोपचार, अग्निशमन उपकरणांचा वापर तसेच आपत्कालीन परिस्थितीत लोकांना सुरक्षितपणे बाहेर काढण्याबाबत प्रशिक्षण देण्यात येणार आहे काय?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="firecrackers" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="firecrackers" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
        
                 
        
             <tr>
          <td>
          <span class="me-3">6) Will 2 Units of 5 kg fire extinguisher and 200 liter capacity water drum be kept in the mandap for fire fighting?</span><br>
          <span class="me-3">अग्निशमनासाठी मंडपात ५ किलो क्षमतेचे A B C प्रकारचे २ नग अग्निशामक तसेच २०० लिटर क्षमतेचे पाण्याचे ड्रम ठेवण्यात येणार आहेत काय?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="extinguisher" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="extinguisher" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
               <tr>
          <td>
          <span class="me-3">7) Will the workers in the board be trained in first aid use of fire fighting equipment and safe evacuation of people in emergency situations?</span><br>
          <span class="me-3">मंडळातील कार्यकर्त्यांना प्रथमाचार अग्निशमन साहित्य वापरण्यात तसेच आपत्कालीन परिस्थिती लोकांना सुखरूप बाहेर काढण्याकरिता प्रशिक्षण देण्यात येणार आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="trained" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="trained" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
                   <!--<tr>
          <td>
          <span class="me-3">8) 2 Units of 5 kg capacity A B C type fire extinguishers and 200 liter capacity water drum will be kept in the pavilion for fire fighting?</span>
          <span class="me-3">अग्निशमन  करीत २ नग ५ किलो  क्षमतेचे  A B C type  फायर एक्स्टिंगशूर तसेच २०० लिटर क्षमतेचे पाण्याचे ड्रम मंडपात ठेवण्यात येणार आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="pavilionfighting" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="pavilionfighting" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>-->
        
        
       
        
         <tr>
          <td>
            <span class="me-3">8) Is the entrance for fire-fighting vehicles provided with a minimum clear height of 4.5 m and width of 6.0 m, and is the access route kept clear at all times for emergency movement?</span><br>
            <span class="me-3">अग्निशमन वाहनासाठी प्रवेशद्वाराची उभी मोकळी उंची किमान 4.5 मी. व रुंदी किमान 6.0 मी. असून, आपत्कालीन हालचालीसाठी प्रवेशमार्ग सदैव मोकळा ठेवण्यात आला आहे का?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="electricalWiring" id="electricalWiringYes" value="yes" required>
              <label class="form-check-label" for="electricalWiringYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="electricalWiring" id="electricalWiringNo" value="no">
              <label class="form-check-label" for="electricalWiringNo">No</label>
            </div>
          </td>
        </tr>
      </tbody>
    </table>

				<div class="row">

					<h6 style="background-color: white; padding: 5px;"
						class="mt-1 rounded-2 ms-2">
						<strong> List Of Documents (with attachment)(कागदपत्रांची
							यादी (संलग्नकांसह)) </strong>
					</h6>
					<div class="alert alert-info mb-2 p-2 ms-2 mb-4">
						<small><strong>Note: </strong> Upload below files only in
							.pdf(Max upto 2 MB)(खालील फाइल .pdf मध्ये अपलोड करा (कमाल २ MB
							पर्यंत))</small>
					</div>
					<input type="hidden" name="filesPath" id="filesPath" />
					<div class="col-md-3">
						<div class="mb-3 mt-3" style="margin-top: 38px;">
							<label for="" class="form-label">	Site Viewer Map with Detailed Information ( तपशीलवार माहितीसह साइट दर्शक नकाशा) <span class="text-danger"
								style="color: red;">*</span>
							</label> <input type="file" class="form-control" id="doc1"
								style="background-image: none;" accept=".pdf" name="policeDepartment" required>
							<div class="invalid-feedback">File selected is either
								greater than 2Mb or not of type .pdf.</div>

						</div>
					</div>
					<div class="col-md-12">
						<div class="mb-5 mt-4 ">
							<div class="form-check">
								<input class="form-check-input" type="checkbox" id="check11"
									name="declaration" value="something" required> <label
									class="form-check-label ms-3 " style="margin-top: -1px;">
									<strong>Terms & condition <span class="text-danger"
										style="color: red;">*</span>:-
								</strong>अन्न वाटपातून विषबाधा किंवा अनुचित प्रकार घडू नये म्हणून अन्नदान करणाऱ्या संस्थांची नोंदणी अन्न व औषध प्रशासनाचे समन्वयातून करुन आवश्यक व्यवस्थापन करणे आवश्यक आहे. त्याची सर्वस्वी जबाबदारी आयोजकाची राहील.<br>
To prevent food poisoning or untoward incidents during food distribution, it is essential to register organizations involved in food donation in coordination with the Food and Drug Administration and to ensure necessary management arrangements are in place. The organizers shall responsible for this.

								</label>
								<div class="invalid-feedback">Please check the
									terms & condition: .</div>
							</div>
						</div>
									
				
					<div class="col-md-12">
						<div class="mb-5 mt-4 ">
							<div class="form-check">
								<input class="form-check-input" type="checkbox" id="check11"
									name="declaration" value="something" required> <label
									class="form-check-label ms-3 " style="margin-top: -1px;">
									<strong>Declaration (घोषणा)<span class="text-danger"
										style="color: red;">*</span>:-
								</strong>The above mentioned information is true to the best of my
									knowledge and belief(वर नमूद केलेली माहिती माझ्या माहितीनुसार
									आणि विश्वासानुसार खरी आहे).
								</label>
								<div class="invalid-feedback">Please check the
									declaration.</div>
							</div>
						</div>
						
																	
						
						
						
						
					<div class="col-md-12 text-start mb-5">
						<div class="text-center">
							<button type="button" class="btn btn-danger btn_sm printMe">
								View and Print</button>
							<button class="btn btn-success btn_sm" type="submit" id="submit"
								>Submit</button>
						</div>
					</div>
				</div>
	</form>
<script type="text/javascript">
$('.printMe').on('click', function () {

    window.print();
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
                                onPageSubmit('<c:out value="${contextRoot}"/>/rtsapplication/saveDikshaBhumiMandapPermission.do');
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

            data.append('idProof1', $("#doc1").get(0).files[0]);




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
                    filesPath = filesPath + basePath + "dikshabhoomiPermission/" + id + value + ","
                    isFileSelected = true;
                }
            }
            $.ajax({
                url: "<c:out value='${contextRoot}'/>/rtsapplication/uploadDocumentdikshaBhoomi.do?id="+id,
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
                    }
                }
            });

            var a = filesPath.substring(0, filesPath.lastIndexOf(","));
            filesPath = filesPath.replace(/\s/g, "");
            $("#filesPath").val(filesPath);
            console.log(filesPath);

        }
    </script>
    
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

                        <h6 style="color:red"><strong>
महापालिकेकडून परवानगी मिळण्यासंबंधीची पध्दती /अटी व शर्ती  :- </strong></h6>

                    </div>

                    <!-- dialog body -->

                    <div class="modal-body" style="color:green">



                       

                       <ul style="color:rgb(3, 125, 76)">

							अन्न वाटपातून विषबाधा किंवा अनुचित प्रकार घडू नये म्हणून अन्नदान करणाऱ्या संस्थांची नोंदणी अन्न व औषध प्रशासनाचे समन्वयातून करुन आवश्यक व्यवस्थापन करणे आवश्यक आहे. त्याची सर्वस्वी जबाबदारी आयोजकाची राहील.<br>
To prevent food poisoning or untoward incidents during food distribution, it is essential to register organizations involved in food donation in coordination with the Food and Drug Administration and to ensure necessary management arrangements are in place. The organizers shall responsible for this.
							

                        </ul>

                    </div>

                    <!-- dialog buttons -->

                    <div class="modal-footer" id="ok"><button type="button"  class="btn btn-primary">Agree</button>                                 
                     <a   class="bg-button btn btn-primary bd-highlight"  href="<c:out value="${contextRoot}"/>/ws/nmc/user/dashboard.do" >Cancel</a>
                    </div>
                    

                </div>

            </div>

        </div>
        