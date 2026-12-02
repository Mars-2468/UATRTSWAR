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
  .doc-card {
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    width: 320px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    text-align: center;
}

.doc-title {
    font-weight: 700;
    margin-bottom: 15px;
    color: #333;
}

.doc-btn {
    width: 100%;
    margin-bottom: 2px;
    font-weight: 600;
    border-radius: 8px;
    padding: 10px;
    transition: 0.3s;
}

/* Hover Effects */
.doc-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 5px 12px rgba(0,0,0,0.2);
}

/* Different feel for blue */
.btn-primary {
    background: linear-gradient(135deg, #0d6efd, #084298);
    border: none;
}

/* Red buttons */
.btn-dangr {
background: lavender;
    border: none;
}
  </style>

<style>
label {
	font-weight: 600;
}

h3 {
	font-weight: 500;
}@page {
  size: legal landscape;
  margin: 10mm;
}
@media print {
  body * {
    visibility: hidden !important;
  }
  #printArea, #printArea * {
    visibility: visible !important;
  }
  #printArea {
    position: absolute !important;
    left: 0 !important;
    top: 0 !important;
    width: 100% !important;
    max-width: 100% !important;
    margin: 0 !important;
    padding: 10px !important;
  }

  .btn, button, .modal, #myModal, .printMe, #submit, .no-print {
    display: none !important;
    visibility: hidden !important;
  }

  #printArea img {
    max-width: 120px !important;
    max-height: 120px !important;
    height: auto !important;
    width: auto !important;
  }

  #printArea table, #printArea .table {
    width: 100% !important;
    max-width: 100% !important;
  }
  
  /* Bootstrap's col-md-* classes only apply above a 768px breakpoint, which
   the print page width does not reliably satisfy - so force the same
   column widths explicitly here to stop fields stacking to full width. */
#printArea .row {
  display: flex !important;
  flex-wrap: wrap !important;
}
#printArea [class*="col-"] {
  box-sizing: border-box !important;
}
#printArea .col-md-3  { flex: 0 0 25%      !important; width: 25%      !important; max-width: 25%      !important; }
#printArea .col-md-4  { flex: 0 0 33.3333% !important; width: 33.3333% !important; max-width: 33.3333% !important; }
#printArea .col-md-5  { flex: 0 0 41.6667% !important; width: 41.6667% !important; max-width: 41.6667% !important; }
#printArea .col-md-6  { flex: 0 0 50%      !important; width: 50%      !important; max-width: 50%      !important; }
#printArea .col-md-10 { flex: 0 0 83.3333% !important; width: 83.3333% !important; max-width: 83.3333% !important; }
#printArea .col-md-12 { flex: 0 0 100%     !important; width: 100%     !important; max-width: 100%     !important; }
}

</style>
<style>

.modal-content {
    position: relative;
    display: -ms-flexbox;
    display: block;
    -ms-flex-direction: column;
    flex-direction: column;
    width: 900PX;
    pointer-events: auto;
    background-color: #fff;
    background-clip: padding-box;
    border: 1px solid rgba(0,0,0,.2);
    border-radius: 0.3rem;
    outline: 0;
    margin-left:-250px;
    margin-top:50px;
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



<script src="https://code.jquery.com/jquery-3.6.3.min.js"
	integrity="sha256-pvPw+upLPUjgMXY0G+8O0xUf+/Im1MZjXxxgOcBQBXU="
	crossorigin="anonymous"></script>



<script>
$(window).on('load', function(){
    
    
    $('#myModal').modal('show');
    
    $('#myModal #ok .btn').on('click', function(e) {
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



                            <li>१. सार्वजनिक उत्सवाचे /समारंभाच्या कालावधीतील समारंभ साजरा करण्याकरीता जी कोणतीही व्यक्ति /संस्था , अस्थायी स्वरूपाचे मंडप इत्यादी उभारण्याकरीता इच्छुक असेल त्याने ‘विहीत नमुन्यात’ उत्सवाच्या/ समारंभाच्या किमान ०४ दिवस अगोदर ऑन लाईन अर्ज सादर करावा .<span class="text-danger"  style="color: red;">*</span>  </li>
                            <li>२. अर्जासोबत खालील दस्ताऐवज सादर करणे अनिवार्य आहे .<span class="text-danger"  style="color: red;">*</span> </li>
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;‍१. पोलिस विभाग व वाहतूक विभाग यांचे ना हरकत व परवानगी पत्र .<span class="text-danger"  style="color: red;">*</span></li>
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;२. प्रस्तावित अस्थायी( तात्पुरते) काम बांधकामाचे / संरचनेचे अचूक मोजमापसह स्थळदर्शक नकाशा .<span class="text-danger" style="color: red;">*</span> </li>
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;३. Provisional No Objection Certificate(अग्निशमन विभाग, नागपुर महानगरपालिका यांचे तात्पुरते ना हरकत प्रमाणपत्र) .<span class="text-danger" style="color: red;">*</span></li> 
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;४. खालील बाबींकरीता साध्या कागदावर हमीपञ सादर करावे .<span class="text-danger" style="color: red;">*</span></li>
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;अ) कोणत्याही रत्यावर/ फुटपाथवर अर्जदाराव्दारे किंवा त्यांचे अधिकृत प्रतिनिधीव्दारे / संस्थाव्दारे खोदकाम व खड्डे  केले जाणार नाहीत .<span class="text-danger" style="color: red;">*</span></li>
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(ब) महाराष्ट्र राज्यात ध्वनी प्रदुषणसंबधी प्रचलनात असलेले नियमांचे तसेच त्यासंबंधी महाराष्ट्र प्रदूषण मंडळाचे मार्गदर्शक तत्त्वांचे काटेकोरपणे &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;अमलबजावणी करावी .<span class="text-danger" style="color: red;">*</span></li>
                            <li>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(क) सार्वजनिक उत्सवाकरीता आवश्यकता असल्यास तात्पुरते विद्युत त पाणी पुरवठाकरीता त्या विभागाची रितसर परवानगी घ्यावी .‍<span class="text-danger" style="color: red;">*</span></li>
                            <li>‍&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(ड) अग्निशमन विभागाचे ना हरकत प्रमाणपञातील नमूद  अटींचे अनुपालन करणे अर्जदारास बंधनकारक राहील .<span class="text-danger" style="color: red;">*</span></li>
                           <!--  <li>५. तसेच प्रवेशद्वाराच्या आकारानुसार  लांबी ३ चौ. मी. आणि रुंदी ३ चौ. मी. असल्यास रु २५० /- आणि त्या पेक्षा अधिक असल्यास रु . ५०० /- मनपा कडे जमा करावे लागेल .<span class="text-danger" style="color: red;">*</span></li>
                            <li>६. सफाई शुल्क  रु . ५००/- आकारण्यात येईल .<span class="text-danger" style="color: red;">*</span></li> -->
                            
                        </ul>

                    </div>

                    <!-- dialog buttons -->

                    <div class="modal-footer" id="ok"><button type="button"  class="btn btn-primary">Agree</button>                                 
                     <a   class="bg-button btn btn-primary bd-highlight"  href="<c:out value="${contextRoot}"/>/ws/nmc/user/dashboard.do" >Cancel</a>
                    </div>
                    

                </div>

            </div>

        </div>
        </head>
<body>

	<form>
	
	<div class="container-fluid mt-2" id="printArea" style="width: 180vh">
			<div class="printable">
				<h3 class="text-center">	<div class="class"><img src="<%=urls%>img/ganesh.png"></div>
				
				Application Form For Ganesh Festival Mandap Permission (गणेशोत्सव मंडप परवानगी)</h3>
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
						<div class="invalid-feedback">Please Enter Valid Name.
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
						<div class="invalid-feedback">Please Enter Valid Surname.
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
							style="background-image: none;" name="email" value="" pattern="^[A-Za-z0-9]+([._%+\-][A-Za-z0-9]+)*@[A-Za-z0-9]+([.\-][A-Za-z0-9]+)*\.[A-Za-z]{2,}$" required>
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
			
			
			

<!-- New Fileds as per Ganesh Mandap  Permission -->

               <div class="col-md-12">
					<div class="mb-3 mt-3 ">
						<label for="primary_full_address" class="form-label lbleng">Name and Address of the Institution / Board(संस्था / मंडळाचे नाव आणि पत्ता)
						</label>

						<textarea class="form-control " rows="2" id="addressforInstitution"
							style="background-image: none;" name="addressforInstitution" maxlength="80" ></textarea>
						
				</div>
				</div>
				
				
               <div class="col-md-12">
					<div class="mb-3 mt-3 ">
						<label for="primary_full_address" class="form-label lbleng">Venue / Address of the event(कार्यक्रमाचे ठिकाण / पत्ता)
						<span
							class="text-danger">*</span></label>

						<textarea class="form-control " rows="2" id="venueaddress"
							style="background-image: none;" name="venueAddress" maxlength="80" required></textarea>
					<div class="invalid-feedback" id="errorFeedback">Please Enter Valid Venue/Event Address.</div>

					</div>
				</div>
			
				<div class="col-md-3">
					<div class="mb-3 mt-0">
						<label for="" class="form-label lbleng">Registration No. if the organization/Board is registered(संस्था/मंडळ नोंदणीकृत असल्यास नोंदणी क्र)</label> <input type="text" class="form-control" id="middle_name"
							style="background-image: none;" placeholder="" name="registrationNo"
							value="" >


					</div>
				</div>

				<div class="col-md-3">
					<div class="mb-3" style="margin-top: 48px;">
						<label for="" class="form-label lbleng">Zone No. (झोन
							क्र.)<span class="text-danger" style="color: red;">*</span>
						</label> <select class="form-select " style="background-image: none;"
							id="main-dropdown" name="zoneNo" required>
							<option value="" selected>-Select Zone-</option>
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
					<div class="mb-3" style="margin-top: 48px;">
						<label for="" class="form-label"> Ward No. (प्रभाग क्र.) <span
							class="text-danger" style="color: red;">*</span></label> <select
							class="form-select" style="background-image: none;"
							id="dependent-dropdown" name="wardNo" disabled required>

							<option value="" selected>-Select Ward-</option>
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
					<div class="mb-3" style="margin-top: 28px;">
						<label for="" class="form-label lbleng">Ganesh Idol is made of which material (गणेशमूर्ती कुठल्या प्रकारची आहे)<span
							class="text-danger">*</span></label> <input type="text"
							class="form-control" 
							style="background-image: none;" name="metal" value=""
							 required >
						<div class="invalid-feedback">Please Enter Valid Ganesh idol made which material.</div>

					</div>
				</div>

<!-- 
				<div class="col-md-3">
					<div class="mb-3 mt-4">
						<label for="" class="form-label">Date of Event/Program
							(कार्यक्रम/कार्यक्रमाची तारीख)<span class="text-danger"
							style="color: red;">*</span>
						</label> <input type="date" class="form-control"
							style="background-image: none;" id="" placeholder=""
							name="eventDate" value="" required>
						<div class="invalid-feedback">Please Enter Valid Date of
							Event.</div>
					</div>
				</div> -->

				<!-- <div class="col-md-6" id="exhibitions">
					<div class="mb-2 mt-2">
						<label for="" class="form-label ">Exhibitions (प्रदर्शने)<span
							class="mand_error" style="color: red;">*</span></label>

						<div class="d-flex mt-2 border rounded  p-2">
							<div class="form-check ms-3 mt-4">
								<input type="radio" class="form-check-input" id="Commercial"
									onclick="Commercial1(this.id)" name="exhibitions" value="1">Commercial/Industrial
								(व्यावसायिक/औद्योगिक)

							</div>

							<div class="form-check ms-3 mt-4">
								<input type="radio" class="form-check-input" id="Charitable"
									onclick="Charitable1(this.id)" name="exhibitions" value="2">Charitable
								Institutions (सेवाभावी संस्था)

							</div>

							<div class="form-check ms-3 mt-4">
								<input type="radio" class="form-check-input" id="Government"
									onclick="Government1(this.id)" name="exhibitions" value="3">Government/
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


 -->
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
									</label> <input type="date" class="form-control" id="pavilionStartDate"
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
									</label> <input type="date" class="form-control" id="pavilionEndDate"
										style="background-image: none;" placeholder=""
										name="pavilionEndDate" value="" required>
									<div class="invalid-feedback">To Date cannot be earlier than the From Date.
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<script>
				$(document).ready(function() {
					function validatePavilionDates() {
						var startVal = $("#pavilionStartDate").val();
						var endVal = $("#pavilionEndDate").val();
						var endEl = document.getElementById("pavilionEndDate");
						if (startVal && endVal && endVal < startVal) {
							endEl.setCustomValidity("To Date cannot be earlier than the From Date.");
						} else {
							endEl.setCustomValidity("");
						}
					}
					$("#pavilionStartDate, #pavilionEndDate").on("change input", validatePavilionDates);
				});
				</script>

				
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



				
				<div class="col-md-3">
					<div class="mb-3 mt-0">
						<label for="" class="form-label lbleng">The total number of devotees who can be present in the mandap at a time(
एकावेळी मंडपात उपस्थित राहू शकणार्‍या एकूण भाविकांची संख्या)</label> <input type="number"
							class="form-control" 
							style="background-image: none;" name="noOfDevotes" value=""
							maxlength="6">

					</div>
				</div>
				
				<div class="col-md-3">
					<div class="mb-3" style="margin-top:73px;">
						<label for="" class="form-label lbleng">Ganesh idol Height (गणेशमूर्तीची उंची)
						<span
							class="text-danger">*</span></label> <input type="number" id="idolHeight"
							class="form-control" min="1" max="50" step="0.01"
							style="background-image: none;" name="height" value="" placeholder="ft."
							maxlength="6" required>
						<div class="invalid-feedback">Please Enter a Valid Height (max 50 ft).</div>

					</div>
				</div>
				
				<div class="col-md-6">

					<div class="mb-2 mt-3">
						<label for="" class="form-label ">Area/Size of Pavilion
							(मंडपचे क्षेत्रफळ/आकार)<span class="text-danger"
							style="color: red;"">*</span>
						</label>
						<div class=" d-flex border rounded " style="height: 95px;">

						<div class="col-md-4 ms-1">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Length (लांबी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number" min="1" max="500" step="0.01" class="form-control" id="pavilionLength"
										style="background-image: none;" placeholder="ft."
										name="pavilionLength" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter a Valid Length (max 500 ft).
									</div>
								</div>
							</div>

							<div class="col-md-4 ms-1">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Breadth (रुंदी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number"  min="1" max="500" step="0.01" class="form-control" id="pavilionBreadth"
										style="background-image: none;" placeholder="ft."
										name="pavilionBreadth" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter a Valid Breadth (max 500 ft).
									</div>
								</div>
							</div>
							<div class="col-md-4" style="margin-right: 25px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Total Size (एकूण आकार)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="totalSize"
										style="background-image: none;" placeholder="ft."
										name="totalSize" rows="4" oninput="multiplyBy(this.form)"
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Size.</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<script>
				$(document).ready(function() {

    $("#pavilionLength, #pavilionBreadth").on("input", function() {
        var length = parseFloat($("#pavilionLength").val()) || 0;
        var breadth = parseFloat($("#pavilionBreadth").val()) || 0;

        var totalSize = length * breadth;
        $("#totalSize").val(totalSize.toFixed(2) + " ft");
    });
				});

</script>

		<!-- Advertisement Size -->
				<div class="col-md-6">

					<div class="mb-2 mt-4">
						<label for="" class="form-label ">Advertisement Size(जाहिरात आकार)<span class="text-danger"
							style="color: red;"">*</span>
						</label>
						<div class=" d-flex border rounded " style="height: 95px;">

								<div class="col-md-4 ms-1">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Length (लांबी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number" min="1" max="50" step="0.01" class="form-control" id="advLength"
										style="background-image: none;" placeholder="ft."
										name="advLength" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter a Valid Length (max 50 ft).
									</div>
								</div>
							</div>

							<div class="col-md-4 ms-1">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Breadth (रुंदी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number"  min="1" max="50" step="0.01" class="form-control" id="advBreadth"
										style="background-image: none;" placeholder="ft."
										name="advBreadth" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter a Valid Breadth (max 50 ft).
									</div>
								</div>
							</div>
							<div class="col-md-4" style="margin-right: 25px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Total Size (एकूण आकार)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="advtotalSize"
										style="background-image: none;" placeholder="ft."
										name="advtotalSize" rows="4"
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Size.</div>
								</div>
							</div>
						
				
				
				</div>
									</div>
															</div>
																	
<!-- Enttery gate Size -->
				<div class="col-md-10">

					<div class="mb-2 mt-3">
						<label for="" class="form-label ">Entry Gate Size (प्रवेशद्वार आकार)<span class="text-danger"
							style="color: red;"">*</span>
						</label>
						<div class="d-flex border rounded" style="height: 95px; width:90%">

							<div class="col-md-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Length (लांबी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number" min="1" max="50" step="0.01" class="form-control" id="gateLength"
										style="background-image: none;" placeholder="ft."
										name="gateLength" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter a Valid Length (max 50 ft).
									</div>
								</div>
							</div>

						<div class="col-md-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label"> Breadth (रुंदी)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="number"  min="1" max="50" step="0.01" class="form-control" id="gateBreadth"
										style="background-image: none;" placeholder="ft."
										name="gateBreadth" rows="4"
										onchange="multiplyBy(this.form)" required></input>
									<div class="invalid-feedback">Please Enter a Valid Breadth (max 50 ft).
									</div>
								</div>
							</div>
						<div class="col-md-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label" style="width: ">Total Size (एकूण आकार)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="gatetotalSize"
										style="background-image: none;" placeholder="ft."
										name="gatetotalSize" rows="4" 
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Size.</div>
								</div>
							</div>
							
							<!-- <div class="col-md-3" style="margin-left: -29px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Entry gate fees (प्रवेश द्वाराचे शुल्क)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="gatefees"
										style="background-image: none;" placeholder=""
										name="fees" rows="4" 
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Gate Fees.</div>
								</div>
							</div> -->
	<div class="col-md-4">
  <div class="mb-3 t-3">
    <label for="ganeshVisarjanSelect" class="form-label lbleng">
      Place of Ganpati Visarjan (गणपती विसर्जन चे ठिकाण) <span class="text-danger">*</span>
    </label>

  <select class="form-control" id="ganeshVisarjanSelect" style="background-image: none;" required>
    <option value="" disabled selected>Select a place</option>
    <option value="Artificial tank Gorewada Ring Road Nagpur">Artificial tank Gorewada Ring Road Nagpur</option>
    <option value="Police line Talav">Police line Talav</option>
    <option value="Koradi">Koradi</option>
    <option value="Kacchivisa Artificial Tank">Kacchivisa Artificial Tank</option>
    
    <option value="Other">Other</option>
</select>

<input type="text"
       class="form-control mt-2"
       id="ganeshVisarjan"
       name="ganeshVisarjan"
       maxlength="80"
       style="display:none;background-image: none;"
       placeholder="Please specify other location" />
<div class="invalid-feedback">
    </div>
  </div>
</div>

<script>
document.getElementById('ganeshVisarjanSelect').addEventListener('change', function () {
    const input = document.getElementById('ganeshVisarjan');
    if (this.value === 'Other') {
        input.style.display = 'block';
        input.required = true;
        input.value = '';
        input.focus();
    } else if (this.value) {
        input.style.display = 'none';
        input.required = false;
        input.value = this.value; // store select value in input
    } else {
        input.style.display = 'none';
        input.required = false;
        input.value = '';
    }
});
</script>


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



															</div>
									
				
				<div class="row">
				
				<!-- 	<div class="col-md-3">
					<div class="mb-3" style="margin-top: 40px;">
						<label for="" class="form-label lbleng">Cleaning charges (सफाई शुल्क) <span
							class="text-danger">*</span></label> <input type="text"
							class="form-control" 
							style="background-image: none;" name="cleaningfees" value="500"
							maxlength="6" required readonly>
						<div class="invalid-feedback">Please Enter Valid Cleaning Fees.</div>

					</div>
				</div> -->
				
				
					<div class="col-md-3">
					<div class="mb-3 mt-5">
						<label for="" class="form-label lbleng">Date of Ganapati immersion(गणपती  विसर्जनाची  तारीख)<span
							class="text-danger">*</span></label> <input type="date" id="ganeshimmersion"
							class="form-control" 
							style="background-image: none;" name="ganeshimmersion" value=""
							 required >
						<div class="invalid-feedback">Date of Ganapati Immersion cannot be a past date or before the Pavilion From Date.</div>

					</div>
				</div>
				<script>
				$(document).ready(function() {
					var todayStr = new Date().toISOString().split('T')[0];
					$("#ganeshimmersion").attr("min", todayStr);
					function validateImmersionDate() {
						var immersionVal = $("#ganeshimmersion").val();
						var pavilionStartVal = $("#pavilionStartDate").val();
						var el = document.getElementById("ganeshimmersion");
						if (immersionVal && immersionVal < todayStr) {
							el.setCustomValidity("Date of Ganapati Immersion cannot be a past date.");
						} else if (immersionVal && pavilionStartVal && immersionVal < pavilionStartVal) {
							el.setCustomValidity("Date of Ganapati Immersion cannot be before the Pavilion From Date.");
						} else {
							el.setCustomValidity("");
						}
					}
					$("#ganeshimmersion, #pavilionStartDate").on("change input", validateImmersionDate);
				});
				</script>
				
				
						<div class="col-md-3">
					<div class="mb-3 mt-5">
						<label for="" class="form-label lbleng">Rout of Visarjan / (मिरवणुकीचा प्रस्तावित मार्ग)<span
							class="text-danger">*</span></label> <input type="text"
							class="form-control" 
							style="background-image: none;" name="route" value=""
							 required >
						<div class="invalid-feedback">Please Enter Route of Visarjan.</div>

					</div>
				</div>
				
				
				<div class="col-md-6">

					<div class="mb-2 mt-5">
						<label for="" class="form-label "> Duration of Sounding Permit
							(ध्वनीक्षेपणाच्या परवानगीचा कालावधी)<span class="text-danger" style="color: red;"">*</span>
						</label>
						<div class=" d-flex border rounded " style="height: 95px;">
							<div class="col-md-5 ms-4">
								<div class="mb-3 mt-2">
						<label for="" class="form-label">From Date (या तारखेपासून)<span class="text-danger"
							style="color: red;">*</span>
						</label> <input type="date" class="form-control"
							style="background-image: none;" id="soundingFromDate" placeholder=""
							name="fromdate" value="" required>
						<div class="invalid-feedback">Please enter a valid Sounding Permit Start date.</div>
					</div>
				</div>
								<div class="col-md-5" style="margin-left: 38px;">
								<div class="mb-3 mt-2">
						<label for="" class="form-label">To Date (या तारीखेपर्यंत)<span class="text-danger"
							style="color: red;">*</span>
						</label> <input type="date" class="form-control"
							style="background-image: none;" id="soundingToDate" placeholder=""
							name="todate" value="" required>
						<div class="invalid-feedback">Sounding Permit End date cannot be earlier than the Start date.</div>
					</div>
				</div>
						</div>
					</div>
				</div>
				<script>
				$(document).ready(function() {
					function validateSoundingDates() {
						var fromVal = $("#soundingFromDate").val();
						var toVal = $("#soundingToDate").val();
						var toEl = document.getElementById("soundingToDate");
						if (fromVal && toVal && toVal < fromVal) {
							toEl.setCustomValidity("Sounding Permit End date cannot be earlier than the Start date.");
						} else {
							toEl.setCustomValidity("");
						}
					}
					$("#soundingFromDate, #soundingToDate").on("change input", validateSoundingDates);
				});
				</script>
				
				
						<div class="col-md-3">
					<div class="mb-3 mt-5">
						<label for="" class="form-label lbleng">Concerned Police Station (संबंधित पोलीस स्टेशन)<span
							class="text-danger">*</span></label> 
<select class="form-select " style="background-image: none;"
							id="main-dropdown" name="policeStation" required>    
														<option value="" selected="">-Select Police Station-</option>
							
							<option value="Ajani Police Station">Ajani Police Station</option>
    <option value="Ambazari Police Station">Ambazari Police Station</option>
    <option value="Bajaj Nagar Police Station">Bajaj Nagar Police Station</option>
    <option value="Beltorodi Police Station">Beltorodi Police Station</option>
        <option value="Bhadewadi Police Station">Bhadewadi Police Station</option>
    
    <option value="Dhantoli Police Station">Dhantoli Police Station</option>
    <option value="Ganeshpeth Police Station">Ganeshpeth Police Station</option>
    <option value="Gittikhadan Police Station">Gittikhadan Police Station</option>
    <option value="Hingna Police Station">Hingna Police Station</option>
    <option value="Hudkeshwar Police Station">Hudkeshwar Police Station</option>
    <option value="Imamwada police station">Imamwada police station</option>
    <option value="Jaripatka Police Station">Jaripatka Police Station</option>
    <option value="Juni kamthi Police Station">Juni kamthi Police Station</option>
    <option value="Kalamna Police Station">Kalamna Police Station</option>
    <option value="Kapil Nagar Police Station">Kapil Nagar Police Station</option>
    <option value="Koradi Police Station">Koradi Police Station</option>
    <option value="Kotwali Police Station">Kotwali Police Station</option>
    <option value="Lakadganj Police Station">Lakadganj Police Station</option>
    <option value="Mankapur Police Station">Mankapur Police Station</option>
    <option value="MIDC Police Station">MIDC Police Station</option>
    <option value="Nandanwan Police Station">Nandanwan Police Station</option>
    <option value="New Kamthi Police Station">New Kamthi Police Station</option>
    <option value="Panchpawli Police Station">Panchpawli Police Station</option>
    <option value="Pardi Police Station">Pardi Police Station</option>
    <option value="Rana Pratap Nagar Police Station">Rana Pratap Nagar Police Station</option>
    <option value="Sadar Police Station">Sadar Police Station</option>
    <option value="Sakkardara Police Station">Sakkardara Police Station</option>
    <option value="Shanti Nagar Police Station">Shanti Nagar Police Station</option>
    <option value="Sitabuldi Police Station">Sitabuldi Police Station</option>
    <option value="Sonegaon Police Station">Sonegaon Police Station</option>
    <option value="Tahsil Police Station">Tahsil Police Station</option>
    <option value="Wadi Police Station">Wadi Police Station</option>
    <option value="Wathoda Police Station">Wathoda Police Station</option>
    <option value="Yashodhara Nagar Police Station">Yashodhara Nagar Police Station</option>
</select>
							
						<div class="invalid-feedback">Please Enter Concerned Police Station.</div>

					</div>
				</div>
				<div class="col-md-3">
					<div class="mb-3 mt-4">
						<label for="" class="form-label lbleng">Where to get power supply / alternative power supply measures (विदुत पुरवठा कुठून घेणार  / पर्यायी विदुत पुरवठ्याची उपाययोजना)<span
							class="text-danger">*</span></label> <input type="text"
							class="form-control" 
							style="background-image: none;" name="powersupply" value=""
							maxlength="75" required >
						<div class="invalid-feedback">Please enter alternative power supply measures.</div>

					</div>
				</div>
				
				
				
				
				
				
				
				
					</div>	
						
					
					
					
	<script>
$(document).ready(function() {
    $("#advLength, #advBreadth").on("input", function() {
        var length = parseFloat($("#advLength").val()) || 0;
        var breadth = parseFloat($("#advBreadth").val()) || 0;

        var totalSize = length * breadth;
        $("#advtotalSize").val(totalSize.toFixed(2) + " ft");
    });
});
</script>


			<!-- 	<div class="col-md-6">
					<div class="mb-2 mt-3">
						<label for="" class="form-label ">Fees Details (फी तपशील)<span
							class="text-danger" style="color: red;"">*</span></label>
						<div class=" d-flex border rounded " style="height: 95px;">

							<div class="col-md-5 ms-4">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Total Size (एकूण आकार)<span
										class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="TotalSize"
										style="background-image: none;" placeholder="sq.mtr"
										name="totalSize" rows="4" oninput="multiplyBy(this.form)"
										required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Size.</div>
								</div>
							</div>

							<div class="col-md-5" style="margin-left: 38px;">
								<div class="mb-3 mt-2">
									<label for="" class="form-label">Fees Applicable(शुल्क
										लागू)<span class="text-danger" style="color: red;">*</span>
									</label> <input type="text" class="form-control" id="Fees"
										style="background-image: none;" placeholder="mtr" name="fees"
										rows="4" oninput="multiplyBy(this.form)" required readonly></input>
									<div class="invalid-feedback">Please Enter Valid Fees.</div>
								</div>
							</div>
						</div>
					</div>
				</div>
 -->
 
 
 
 
				
				
				<h6 style="background-color: #dce2e8; padding: 10px;"
				class="rounded-2">
						<strong> Requirements for No Objection Certificate of Fire Department (अग्निशमन विभागाच्या ना हरकत प्रमाणपत्राची आवश्यकता)</strong>
			</h6>
			<div class="row">
			
					

		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		 <table class="table table-grid" id="fireSafetyTable">
      <tbody>
        <tr>
          <td>
            <span class="me-3">Is the height of the idol to be installed more than 4 feet?</span><br>
            <span class="me-3">स्थापन करण्यात येणाऱ्या मूर्तीची उंची ४ फूट पेक्षा जास्त आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="idol" id="idolHeightYes" value="yes" required>
              <label class="form-check-label" for="idolHeightYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="idol" id="idolHeightNo" value="no">
              <label class="form-check-label" for="idolHeightNo">No</label>
            </div>
          </td>
        </tr>
        
        <!-- Repeat the following code for each question -->
        
        <tr>
          <td>
            <span class="me-3">Will the cloth, mat, wood, bamboo, wooden poles used in the tent be made fireproof?</span><br>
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
 <span class="me-3">Is there a minimum 9 meter wide path for fire fighting vehicles to reach the pavilion?</span><br>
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
   <span class="me-3">Will there be at least 4.50 meters free space around the mandap so that the fire does not spread in the surrounding buildings?</span><br>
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
   <span class="me-3">Is there 3 meter wide gates/ways/doors available in opposite directions for safe evacuation of citizens in case of emergency?</span><br>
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
 <span class="me-3">Will the members of committee be trained for First-aid,  fire fighting equipment and safe evacuation of people in emergency situations?</span><br>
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
          <span class="me-3">Will all types of electrical equipment and wiring be done safely and as per the standards of the Electricity Department? </span><br>
          <span class="me-3">सर्व प्रकारची विद्युत उपकरणे व तारांची जोडणी हि सुरक्षित तथा विद्युत विभागाच्या मानकाप्रमाणे करण्यात येणार आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="wiring" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="wiring" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
          <tr>
          <td>
          <span class="me-3">Will alternate power arrangements be made available in the form of emergency generators?</span><br>
          <span class="me-3">आपत्कालीन परिस्थिती जनरेटर च्या स्वरूपात पर्यायी विधुत व्यवस्था उपल उपलब्ध ठेवण्यात येणार आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="generators" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="generators" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        
             <tr>
          <td>
          <span class="me-3">Will 2 Units of 5 kg fire extinguisher and 200 liter capacity water drum be kept in the mandap for fire fighting?</span><br>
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
          <span class="me-3">Will the workers in the board be trained in first aid use of fire fighting equipment and safe evacuation of people in emergency situations?</span><br>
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
        
        
                   <tr>
          <td>
          <span class="me-3">2 Units of 5 kg capacity A B C type fire extinguishers and 200 liter capacity water drum will be kept in the pavilion for fire fighting?</span>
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
        </tr>
        
        
        <tr>
          <td>
          <span class="me-3">Is permission taken for loudspeakers?</span>
          <span class="me-3">लाऊड स्पीकर ची परवानगी घेतली आहे काय ?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="loudspeaker" id="tentMaterialYes" value="yes" required>
              <label class="form-check-label" for="tentMaterialYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="loudspeaker" id="tentMaterialNo" value="no">
              <label class="form-check-label" for="tentMaterialNo">No</label>
            </div>
          </td>
        </tr>
        
        <!-- new -->
         <tr>
          <td>
            <span class="me-3">Has all electrical wiring and equipment installation in the pandal been carried out by a Licensed Electrical Contractor as per applicable safety standards?</span><br>
            <span class="me-3">मंडपातील संपूर्ण विद्युत वायरिंग व उपकरणांची स्थापना परवानाधारक विद्युत कंत्राटदारामार्फत लागू सुरक्षा मानकांनुसार करण्यात आले आहे का?
            </span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="parkingStorage" id="parkingStorageYes" value="yes" required>
              <label class="form-check-label" for="parkingStorageYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="parkingStorage" id="parkingStorageNo" value="no">
              <label class="form-check-label" for="parkingStorageNo">No</label>
            </div>
          </td>
        </tr>
        
         <tr>
          <td>
            <span class="me-3">Has approved Fire-Retardant Treatment been provided to all fabric/cloth used for the pandal?</span><br>
            <span class="me-3">मंडपासाठी वापरण्यात आलेल्या सर्व कापडी आच्छादनास मान्यताप्राप्त Fire-Retardant Treatment करण्यात आले आहे का?</span>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="pandal" id="pandalYes" value="yes" required>
              <label class="form-check-label" for="pandalYes">Yes</label>
            </div>
          </td>
          <td>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="pandal" id="pandalNo" value="no">
              <label class="form-check-label" for="pandalNo">No</label>
            </div>
          </td>
        </tr>
        
         <tr>
          <td>
            <span class="me-3">Is the entrance for fire-fighting vehicles provided with a minimum clear height of 4.5 m and width of 6.0 m, and is the access route kept clear at all times for emergency movement?</span><br>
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
					<div class="col-md-5">
						<div class="mb-3 mt-2">
							<label for="" class="form-label">Site Viewer Map with Detailed Information ( तपशीलवार माहितीसह साइट दर्शक नकाशा)
							<span class="text-danger"
							style="color: red;">*</span> </label> <input type="file" class="form-control" id="doc1"
								style="background-image: none;" name="policeDepartment" accept=".pdf" required>
						<div class="invalid-feedback">File selected is either
							greater than 2Mb or not of type .pdf.</div>

						</div>
					</div>
    
					
					<div class="col-md-5">
					<div class="mb-3 mt-0">
						<label for="" class="form-label"> Download and upload signed Affidavit<br>(
स्वाक्षरी केलेले प्रतिज्ञापत्र डाउनलोड आणि अपलोड करा) <span class="text-danger"
							style="color: red;">*</span> <a class="fa fa-download"
							onClick="downloadFile()" style="color: blue;"> </a>
						</label> <input type="file" class="form-control"
							style="background-image: none;" id="doc2" placeholder=""
							name="letterOfGuarantee" accept=".pdf" required>
						<div class="invalid-feedback">File selected is either
							greater than 2Mb or not of type .pdf.</div>

					</div>
				</div>
				
				
					<div class="col-md-5">
					<div class="mb-3 mt-0">
						<label for="" class="form-label"> Affidavit as per High Court order<br>(मा. उच्च न्यायालयाच्या नागपुर खडंपीठ आदेशानुसार प्रतिज्ञापत्र) <a class="fa fa-download"
							onClick="downloadFile2()" style="color: blue;"> </a>
						</label> <input type="file" class="form-control"
							style="background-image: none;" id="doc3" placeholder=""
							name="letterOfGuarantee" accept=".pdf" >
						<div class="invalid-feedback">File selected is either
							greater than 2Mb or not of type .pdf.</div>

					</div>
				</div>
					<div class="col-md-5">
        <div class="mb-3 mt-5">
            <a href="<c:out value='${contextRoot}'/>/pages/citizendocument/Notification regarding Sound System.pdf"
               target="_blank" class="btn btn-dangr doc-btn">
                📑 Notification regarding Sound System
                <i class="fa fa-download" style="color: blue;"></i>
            </a>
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
           	        $("#submit").attr("disabled", true);
                   	isUploadInProgress = true;
                   	upload(function(status) {
                   	    if (status === true || status === 'true') {
                   	        onPageSubmit('<c:out value="${contextRoot}"/>/rtsapplication/saveGaneshMandapPermission.do');
                   	    } else {
                   	        $("#submit").attr("disabled", false);
                   	        alert("Something Went Wrong!!");
                   	        
                   	    }
                   	    isUploadInProgress = false; // Reset the flag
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

            data.append('idProof2', $("#doc2").get(0).files[0]);

            data.append('idProof3', $("#doc3").get(0).files[0]);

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
                    filesPath = filesPath + basePath + "ganeshPermission/" + id + value + ","
                    isFileSelected = true;
                }
            }
            $.ajax({
                url: "<c:out value='${contextRoot}'/>/rtsapplication/uploadDocumentganesh.do?id="+id,
                type: 'POST',
                data: data,
                cache: false,
                dataType: 'json',
                processData: false,
                contentType: false,
                async: false, 
                success: function(data) {
                    var status = data.status;
                    if (callback && typeof callback === 'function') {
                        callback(status);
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

    
    
    function downloadFile() {
        var fileUrl = "<c:out value="${contextRoot}"/>/pages/citizendocument/Affidavit.pdf";
        var fileName = "Affidavit.pdf";
        
        var downloadLink = document.createElement("a");
        downloadLink.href = fileUrl;
        downloadLink.download = fileName;
        document.body.appendChild(downloadLink);
        downloadLink.click();
        document.body.removeChild(downloadLink);
    }
    
    function downloadFile2() {
        var fileUrl = "<c:out value="${contextRoot}"/>/pages/citizendocument/Affidavit100stamp.pdf";
        var fileName = "Affidavit100stamp.pdf";
        
        var downloadLink = document.createElement("a");
        downloadLink.href = fileUrl;
        downloadLink.download = fileName;
        document.body.appendChild(downloadLink);
        downloadLink.click();
        document.body.removeChild(downloadLink);
    }
</script>