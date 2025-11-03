@extends('layouts.admin.app')

@section('content')

<style>
  /* Modal Design */
  .modal-content {
    border-radius: 8px; 
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
  }

  .modal-body {
    font-size: 1rem;
    line-height: 1.5;
  }

  /* Order Details */
  .order-details p {
    margin-bottom: 0.5rem;
  }

  .order-details strong {
    color: #343a40;
  }

  /* Order Tracking Timeline */
  .timeline {
    list-style-type: none;
    position: relative;
    padding-left: 0;
  }

  .timeline:before {
    content: '';
    background: #28a745;
    position: absolute;
    top: 0;
    left: 24px;
    width: 3px;
    height: 100%;
  }

  .timeline-item {
    position: relative;
    margin: 20px 0;
    padding-left: 60px;
  }

  .timeline-item:before {
    content: '';
    background: #fff;
    border: 3px solid #28a745; 
    position: absolute;
    top: 0;
    left: 15px;
    width: 20px; /* Smaller width */
    height: 20px; /* Smaller height */
    border-radius: 50%;
  }

  .timeline-item .badge {
    font-size: 0.875rem;
  }

  /* POD Image */
  .pod-image {
    border-radius: 4px;
    border: 1px solid #dee2e6;
    transition: transform 0.3s ease;
  }

  .pod-image:hover {
    transform: scale(1.1);
  }

  .modal-footer {
    background-color: #f8f9fa;
    border-top: 1px solid #dee2e6;
  }

  /* Badge Icons */
  .badge-icon {
    margin-right: 8px;
  }

    /* Custom styling for the search box */
    .dataTables_filter {
        text-align: left !important; /* Align search box to the left */
    }

    /* Styling the input box inside the search filter */
    .dataTables_filter input {
        background-color: red;  /* Red background color */
        color: black;           /* Text color */
        border: none;
        padding: 5px;
        border-radius: 4px;
        padding-left: 30px;     /* Space for the magnifier icon */
        background-image: url('https://cdn-icons-png.flaticon.com/512/622/622669.png'); /* Magnifier icon */
        background-size: 20px;
        background-position: 5px center;
        background-repeat: no-repeat;
        float: left;
    }

    /* Optional: Hover effect */
    .dataTables_filter input:focus {
        outline: none;
        background-color: darkred;
    }
</style>
<style>
    /* Align the export button to the right */
    .dt-buttons {
        float: right;  /* Align the buttons to the right */
    }

    /* Custom styles for the export button */
    .btn-export {
        background-color: #007bff;  /* Bootstrap primary blue color */
        color: white;
        border-radius: 4px;
        padding: 5px 10px;
        border: none;
        font-size: 14px;
        float: right;
    }

    .btn-export i {
        margin-right: 5px;  /* Space between icon and text */
    }

    /* Change button color on hover */
    .btn-export:hover {
        background-color: #0056b3;  /* Darker blue */
        color: white;
    }

    /* Ensure the search box aligns to the left */
    .dataTables_filter {
        text-align: left !important;
    }
    #datatable_filter{
        float: left;
    }
    #datatable_wrapper > div.dt-buttons{
        float: right;
    }

    /* Custom styling for the search input box */
  
</style>
<style>
    /* Custom styling for the sort button */
    .btn-sort {
        background-color: #28a745;  /* Bootstrap success green color */
        color: white;
        border-radius: 4px;
        padding: 5px 10px;
        border: none;
        font-size: 14px;
        margin-left: 5px;  /* Add space between export and sort buttons */
    }

    .btn-sort i {
        margin-right: 5px;  /* Space between icon and text */
    }

    /* Change button color on hover */
    .btn-sort:hover {
        background-color: #218838;  /* Darker green */
        color: white;
    }

    /* Existing styles for the export button */
    .btn-export {
        background-color: #007bff;
        color: white;
        border-radius: 4px;
        padding: 5px 10px;
        border: none;
        font-size: 14px;
    }

    .btn-export i {
        margin-right: 5px;
    }

    .btn-export:hover {
        background-color: #0056b3;
        color: white;
    }

    /* Align buttons to the right */
    .dt-buttons {
        float: right;
    }

    /* Custom styling for the search input box */
    .dataTables_filter input {
        background-color: red;
        color: white;
        border: none;
        padding: 5px;
        border-radius: 4px;
        padding-left: 30px;
        background-image: url('https://cdn-icons-png.flaticon.com/512/622/622669.png');
        background-size: 20px;
        background-position: 5px center;
        background-repeat: no-repeat;
    }

    .dataTables_filter {
        text-align: left !important;
    }
    
    .card-body{
        position: relative;
    }
</style>
<!-- Bootstrap CSS -->
{{-- <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script> --}}


@if(session('success'))
    <div class="alert alert-success">
        {!! session('success') !!}
    </div>
@endif

@if($errors->has('import'))
    <div class="alert alert-danger">
        {!! $errors->first('import') !!}
    </div>
@endif 
<form action="{{route('pdf-selected-ids')}}" method="POST"> @csrf
<section class="section">    
    <div class="row">
        <div class="col-lg-12">
            <div class="card downloadSec">
                <div class="card-body"> 
                    <div class="selectSet">
                        @if(Auth::user()->getRoleNames()[0] == 'OBS Warehouse team')
                            <div class="flxSlct"><select name="assign_driver" id="assign_driver" class="form-control">
                                <option value="">select Driver</option>
                                @foreach ($drivers as $driver)
                                    <option value="{{ $driver->id }}">{{ $driver->name }}</option>
                                @endforeach
                            </select></div>
                            <a class="selectedIDdispatced SuBtn" id="selectedIDdispatced"> Assign Driver</a>
                        @endif 
                    </div> 

                   <div class="scrollOvr scroll-container">
                    <table id="datatable" class="table">
                        <thead class="mobileHide">
                                
                            <tr>
                            
                                @if($userRoles[0] == 'Dispatch Team' || $userRoles[0] == 'OBS Warehouse team') 
                                    <th><img src="{{ asset('all_image/pdffile.png') }}" title="Multiple Blank POD Download" alt="Hand Icon" style="width: 28px; height: 28px;"></th>
                                @endif
                                @if($userRoles[0] == 'OBS Warehouse team') 
                                    <th><img src="{{ asset('all_image/dispatched.png') }}" title="Assign Driver" alt="Hand Icon" style="width: 28px; height: 28px;"></th>
                                @endif
                                <th><img src="{{ asset('all_image/down.png') }}" title="Download Signed POD Zip" alt="Hand Icon" style="width: 28px; height: 28px;"></th>
                                <th class='d-none'>Id</th>                                
                                <th >VIN Record ID</th>
                                <th>Name</th>                                
                                <th>Mobile</th>
                                <th>Email</th>
                                <th >Country</th>
                                <th >State</th>
                                <th>Address</th>
                                <th >Driver Name</th>
                                <th class='d-none'>Order Item</th>
                                <th class='d-none'>Quantity</th>
                                <th class='d-none'>Postal Code / Zip</th>
                                <th class='d-none'>Location</th>
                                <th class='d-none'>Brand</th>
                                <th class='d-none'>Model Description</th>
                                <th class='d-none'>Branch</th>
                                <th class='d-none'>Engine Type</th>
                                <th class='d-none'>Transmission</th>
                                <th class='d-none'>VIN Number</th>
                                <th class='d-none'>Base Model</th>
                                <th class='d-none'>Invoice Date</th>
                                <th class='d-none'>Order Note</th>
                                <th>Status</th>
                                <th>Delivery Note</th>

                               
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                        
                            @foreach ($data as $key => $item)
                            <tr class="flexTbl">
                                @if($userRoles[0] == 'Dispatch Team' || $userRoles[0] == 'OBS Warehouse team')
                                    <td class="mobileHide"> 
                                        @if($item->status == 'Ready for Dispatch' || $item->status == 'Dispatched' )
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" name="selectedIdPdf[]" id="selectedIdPdf" value="{{$item->id}}">PDF
                                            </div>
                                        @endif
                                    </td>
                                @endif

                                 @if($userRoles[0] == 'OBS Warehouse team')
                                 <td>
                                    @if($item->status == 'Ready for Dispatch')
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" name="selectedId[]" id="selectedId" value="{{$item->id}}">Dispatch
                                        </div>
                                    @endif
                                </td>
                                @endif
                                <td>
                                    @if($item->status == 'Delivered')
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" name="selected_pdf_zip[]" id="selected_pdf_zip" value="{{$item->id}}">
                                        </div>
                                    @endif
                                </td>
                                </form>
                                <td class='d-none'><span class="mobileShow">Id :</span> {{ $key + 1 }}</td>
                                <td class='mobileHide'>{{ $item->vin_record_number }}</td>
                                <td><span class="mobileShow">First Name :</span> {{ $item->client_name }} {{ $item->client_last_name }}</td>

                                <td><span class="mobileShow">Mobile :</span> {{ $item->country_code }} {{ $item->mobile_number }}</td>
                                <td><span class="mobileShow">Email :</span> {{ $item->email }}</td>
                                <td><span class="mobileShow">Country :</span> {{ $item->countries->country_name }}</td>
                                <td><span class="mobileShow">State :</span> {{ $item->cities->city_name }}</td>
                                <td><span class="mobileShow">Address :</span> {{ $item->address }}</td>
                                <td><span class="mobileShow">Driver Name :</span> @if($item->assign_driver){{ $item->assign_driver->name }} @endif</td>
                                <td class='d-none'><span class="mobileShow">Order Item :</span> 
                                    @if(!empty($item->orderItems))
                                    {{ $item->orderItems->title }}
                                    @endif
                                </td>
                                <td class="centerTxt d-none"><span class="mobileShow">Quantity :</span> {{ $item->quantity }}</td>
                                <td class='d-none'>{{ $item->zip_code }}</td>
                                <td class='d-none'>{{ $item->location }}</td>
                                <td class='d-none'>{{ $item->brand }}</td>
                                <td class='d-none'>{{ $item->description }}</td>
                                <td class='d-none'>{{ $item->branch }}</td>
                                <td class='d-none'>{{ $item->engine_type }}</td>
                                <td class='d-none'>{{ $item->transmission }}</td>
                                <td class='d-none'>{{ $item->vin_number }}</td>
                                <td class='d-none'>{{ $item->base_model }}</td>
                                <td class='d-none'>{{ $item->invoice_date }}</td>   
                                <td class='d-none'>{{ $item->order_note }}</td>                                
                                <td><span class="mobileShow">Status :</span>
                                    @switch($item->status)
                                    @case('Confrim Order')
                                        <span class="badge bg-success">Confirm Order</span>
                                    @break

                                    @case('Unanswered')
                                    <span class="badge bg-danger">Unanswered</span>
                                    @break

                                    @case('Improper Response')
                                    <span class="badge bg-primary">Improper Response</span>
                                    @break


                                    @case('Shipping')
                                        <span class="badge bg-info">Shipping</span>
                                    @break
                                    @case('Pick and Packging')
                                    <span class="badge bg-warning text-dark">Pick and Packaging</span>
                                    @break
                                    @case('Ready for Dispatch')
                                    <span class="badge bg-primary">Ready for Dispatch</span>
                                    @break
                                    @case('Dispatched')
                                    <span class="badge bg-success">Dispatched</span>
                                    @break
                                    @case('Out for delivery')
                                    <span class="badge bg-info">Out for Delivery</span>
                                    @break
                                    @case('Delivered')
                                    <span class="badge bg-success">Delivered</span>
                                    @break
                                    @case('Un Delivered')
                                    <span class="badge bg-danger">Un Delivered</span>
                                    @break
                                    @case('back to Warehouse')
                                    <span class="badge bg-secondary">Back to Warehouse</span>
                                    @break
                                    @default
                                    <span class="badge bg-warning text-white">Pending</span>
                                    @endswitch
                                </td>
                                    
                                    @if($item->status == 'Delivered')
                                        <td>
                                            @if($item->delevery_type == 'manual')
                                                <a href="{{ $item->delevery_profe }}" target="_blank">
                                                    <img class="text-small pdfIcn" src="{{ asset('all_image/pdf_black.png') }}" hight="100" wight="100" alt="PDF Icon">
                                                </a>
                                            @else
                                                <a href="{{ $item->delevery_profe }}" target="_blank">
                                                    <img class="text-small pdfIcn" src="{{ asset('pdf/pdf_red.png') }}" alt="PDF Icon">
                                                </a>
                                            @endif
                                        </td>
                                    @else

                                        <td class="dskhde"><span></span></td>

                                    @endif
                                
                                <td>
                                    <div class="ThreeBtns">
                                        <a href="#" data-bs-toggle="modal" data-bs-target="#orderModal{{ $item->id }}" class="btn btn-outline-success btn-sm bi bi-eye-fill"></a>
                                    @can('Manage Order Edit')
                                        @if($userRoles[0] == $userrole)
                                            @if(array_search($item->status,$data_status))
                                                <a href="{{ route('manage-order-edit', $item->id) }}" class="btn btn-outline-primary btn-sm bi bi-pencil-square"></a>
                                            @endif
                                        @endif
                                    @endcan
                                    @can('Manage Order Delete')
                                        @if(array_search($item->status, $data_status))
                                            <!-- Delete Button triggers Modal -->
                                            <a href="#" data-bs-toggle="modal" data-bs-target="#deleteModal{{ $item->id }}" class="btn btn-outline-danger btn-sm bi bi-trash-fill"></a>
                                        @endif
                                    @endcan
                                    @can('Manage Order status')
                                        @if($userRoles[0] == $userrole)
                                            @if(array_search($item->status,$data_status))
                                                <a href="{{ route('manage-order-change-status', $item->id) }}" class="btn btn-outline-primary btn-sm bi bi-pencil-square"></a>
                                            @endif
                                        @endif
                                    @endcan
                                    </div>
                                </td>
                                <!-- Delete Confirmation Modal -->
                                    <div class="modal fade dltModal" id="deleteModal{{ $item->id }}" tabindex="-1" aria-labelledby="deleteModalLabel{{ $item->id }}" aria-hidden="true">
                                        <div class="modal-dialog modal-dialog-centered">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h5 class="modal-title dltTxt" id="deleteModalLabel{{ $item->id }}">Confirm Delete</h5>
                                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                </div>
                                                <div class="modal-body">
                                                    Are you sure you want to delete this order?
                                                </div>
                                                <div class="modal-footer">
                                                    <button type="button" class="btn btn-secondary comnBtn blkBtn" data-bs-dismiss="modal">Cancel</button>
                                                    <!-- Trigger the delete route on confirmation -->
                                                    <a href="{{ route('manage-order-delete', $item->id) }}" class="btn btn-danger comnBtn">Delete</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                            </tr>

                          <!-- Order Details Modal -->
                          <div class="modal fade" id="orderModal{{ $item->id }}" tabindex="-1" aria-labelledby="orderModalLabel" aria-hidden="true">
                                <div class="modal-dialog modal-lg">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title" id="orderModalLabel">Order Details</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                        </div>
                                        <div class="modal-body modalBdy">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p><strong>VIN: VIN Record ID:</strong> {{ $item->vin_record_number }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>First Name:</strong> {{ $item->client_name }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Last Name:</strong> {{ $item->client_last_name }}</p>
                                                </div>                                               
                                                <div class="col-md-6"> 
                                                    <p><strong>Mobile:</strong> {{ $item->country_code }} {{ $item->mobile_number }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Email:</strong> {{ $item->email }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Address:</strong> {{ $item->address }}</p>
                                                </div>
                                                @if(!empty($item->countries))
                                                    <div class="col-md-6">
                                                        <p><strong>Country:</strong> {{ $item->countries->country_name }}</p>
                                                    </div>
                                                @endif
                                                @if(!empty($item->cities))
                                                    <div class="col-md-6">
                                                        <p><strong>State:</strong> {{ $item->cities->city_name }}</p>
                                                    </div>
                                                @endif
                                                <div class="col-md-6">
                                                    <p><strong>Postal Code / Zip:</strong> {{ $item->zip_code }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Location</strong> {{ $item->location }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Brand:</strong> {{ $item->brand }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Model Description:</strong> {{ $item->description }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Branch:</strong> {{ $item->branch }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Engine Type:</strong> {{ $item->engine_type }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Transmission:</strong> {{ $item->transmission }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>VIN Number:</strong> {{ $item->vin_number }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Base Model:</strong> {{ $item->base_model }}</p>
                                                </div>
                                                
                                                <div class="col-md-6">
                                                    <p><strong>Invoice Date:</strong> {{ $item->invoice_date }}</p>
                                                </div>
                                                
                                                <div class="col-md-6">
                                                    <p><strong>Order Item:</strong> {{ $item->orderItems->title }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Quantity:</strong> {{ $item->quantity }}</p>
                                                </div>
                                                <div class="col-md-6">
                                                    <p><strong>Status:</strong> 
                                                    @switch($item->status)
                                                        @case('Confrim Order')
                                                        <span class="badge bg-success">Confirm Order</span>
                                                        @break
                                                        @case('Unanswered')
                                                        <span class="badge bg-danger">Unanswered</span>
                                                        @break

                                                        @case('Improper Response')
                                                        <span class="badge bg-primary">Improper Response</span>
                                                        @break
                                                        @case('Shipping')
                                                        <span class="badge bg-info">Shipping</span>
                                                        @break
                                                        @case('Pick and Packging')
                                                        <span class="badge bg-warning text-dark">Pick and Packging</span>
                                                        @break
                                                        @case('Ready for Dispatch')
                                                        <span class="badge bg-primary">Ready for Dispatch</span>
                                                        @break
                                                        @case('Dispatched')
                                                        <span class="badge bg-success">Dispatched</span>
                                                        @break
                                                        @case('Out for delivery')
                                                        <span class="badge bg-info">Out for Delivery</span>
                                                        @break
                                                        @case('Delivered')
                                                        <span class="badge bg-success">Delivered</span>
                                                        @break
                                                        @case('back to Warehouse')
                                                            <span class="badge bg-secondary">Back to Warehouse</span>
                                                        @break
                                                        @case('Un Delivered')
                                                        <span class="badge bg-danger">Un Delivered</span>
                                                        @break
                                                        @default
                                                        <span class="badge bg-warning text-white">Pending</span>
                                                    @endswitch
                                                    </p>
                                                </div>

                                                @if(!empty($item->dispatched_date))
                                                    <div class="col-md-6">
                                                        <p><strong>Dispatched Date:</strong> {{ date('Y-m-d h:i:s A', strtotime($item->dispatched_date)) }}</p>
                                                    </div>
                                                @endif
                                                @if(!empty($item->tracking_number))
                                                    <div class="col-md-6">
                                                        <p><strong>Tracking Number:</strong> {{ $item->tracking_number }}</p>
                                                    </div>
                                                @endif
                                                
                                                <div class="col-md-12">
                                                    @if(!empty($item->order_note)) 
                                                    <p><strong>Order Note:</strong> {{ $item->order_note }}</p>
                                                    @endif
                                                </div>

                                                <div class="col-md-12">
                                                    @if(!empty($item->assign_driver)) 
                                                    <p><strong>Order Asign Driver:</strong> {{ $item->assign_driver->name }}</p>
                                                    @endif
                                                </div>

                                                @if($item->status == 'Delivered')
                                                    @if($item->delevery_type == 'manual')
                                                        <div class="col-md-6 prfImg">
                                                        <strong>Proof of Delivery:</strong>
                                                            <a href="{{ asset('all_image/' . $item->delevery_profe) }}" target="_blank">
                                                                <img class="text-small pdfIcn" src="{{ asset('all_image/' . $item->delevery_profe) }}" hight="100" wight="100" alt="PDF">
                                                            </a>
                                                        </div>  

                                                    @endif
                                                @endif

                                                @if(!empty($item->signed_pod))
                                                    <div class="col-md-6 prfImg">
                                                        <strong>Proof of Delivery:</strong>
                                                        <a href="{{ asset('all_image/' . $item->signed_pod) }}" target="_blank">
                                                            <img src="{{ asset('all_image/' . $item->signed_pod) }}" height="100" width="100" alt="Signed POD">
                                                        </a>
                                                    </div>
                                                @endif

                                                @if(!empty($item->digital_signature))
                                                    <div class="col-md-6 prfImg">
                                                        <strong>Digital Signature:</strong>
                                                        <a href="{{ asset('upload/' . $item->digital_signature) }}" target="_blank">
                                                            <img src="{{ asset('upload/' . $item->digital_signature) }}" height="100" width="100" alt="Signed POD">
                                                        </a>
                                                    </div>
                                                @endif

                                                @if(!empty($item->reason))
                                                    <div class="col-md-12">
                                                        <p><strong>Reason:</strong> {{ $item->reason }}</p>
                                                    </div>
                                                @endif
                                            </div>

                                            <!-- Order Tracking Timeline -->
                                            <div class="trackOdr">
                                                <strong>Track Your Order:</strong>
                                            <ul class="timeline">
                                                @foreach ($item->orders_date as $row)
                                                <li class="timeline-item">
                                                    @switch($row->order_status)
                                                        @case('Pending')
                                                        <span class="badge bg-warning badge-icon"><i class="bi bi-check-circle"></i></span>Pending
                                                        @break
                                                        @case('Confrim Order')
                                                        <span class="badge bg-success badge-icon"><i class="bi bi-check-circle"></i></span> Confirm Order
                                                        @break
                                                        @case('Unanswered')
                                                        <span class="badge bg-danger"><i class="bi bi-telephone-x"></i></span> Unanswered
                                                        @break

                                                        @case('Improper Response')
                                                        <span class="badge bg-primary badge-icon"><i class="bi bi-telephone-inbound"></i></span> Improper Response
                                                        @break
                                                        @case('Shipping')
                                                        <span class="badge bg-info badge-icon"><i class="bi bi-truck"></i></span> Shipping
                                                        @break
                                                        @case('Pick and Packging')
                                                        <span class="badge bg-warning badge-icon"><i class="bi bi-box-seam"></i></span> Pick and Packging
                                                        @break
                                                        @case('Ready for Dispatch')
                                                        <span class="badge bg-primary badge-icon"><i class="bi bi-box-arrow-up"></i></span> Ready for Dispatch
                                                        @break
                                                        @case('Dispatched')
                                                        <span class="badge bg-success badge-icon"><i class="bi bi-truck"></i></span> Dispatched
                                                        @break
                                                        @case('Out for delivery')
                                                        <span class="badge bg-info badge-icon"><i class="bi bi-person-check"></i></span> Out for Delivery
                                                        @break
                                                        @case('Delivered')
                                                        <span class="badge bg-success badge-icon"><i class="bi bi-box"></i></span> Delivered
                                                        @break
                                                        @case('back to Warehouse')
                                                            <span class="badge bg-danger badge-icon"><i class="bi bi-exclamation-circle"></i></span> Back to Warehouse
                                                        @break
                                                        @case('Un Delivered')
                                                            <span class="badge bg-danger badge-icon"><i class="bi bi-exclamation-circle"></i></span> Un Delivered
                                                        @break
                                                        @default
                                                    @endswitch
                                                    : <span class="badge bg-secondary"> {{ $row->date }}</span>
                                                </li>
                                                @endforeach
                                            </ul>
                                            </div>
                                        </div>

                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary comnBtn" data-bs-dismiss="modal">Close</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            @endforeach
                        </tbody>
                    </table>
                   </div>
                </div>
                <div class="paddRts">@if($userRoles[0] == 'Dispatch Team' || $userRoles[0] == 'OBS Warehouse team')    
                    <button class="btn btn-info downloadButton">Multiple Blank POD Download</button>
                   
                @endif
                <button class="btn btn-info downloadButton">Download Signed POD Zip</button>
            </div>

            </div>
        </div>
    </div> 
     
</section>
<script>
    $(document).ready(function() {


        $('#selectedIDdispatced').click(function() {
            let selectedIds = [];

                            let selectedDriver = document.getElementById('assign_driver').value;
                            console.log(selectedDriver); // This will print the selected value
                            
                            // Collect all checked checkboxes with name="selectedId[]"
                            document.querySelectorAll('input[name="selectedId[]"]:checked').forEach(function (checkbox) {
                                selectedIds.push(checkbox.value);
                            });

                            if (selectedIds.length === 0) {
                                toastr.error('Please Select Orders That Are  Ready for Dispatch .');
                                return;
                            }
                            if (!selectedDriver) {
                                toastr.error('Please select a driver');
                                return;
                            }

                            let confirmation = confirm(`Are you sure you want to change the status of ${selectedIds.length} selected Orders?`);

                            if (confirmation) {
                                $.ajax({
                                    url: '/update-selected-ids',
                                    method: 'POST',
                                    data: {
                                        orderId: selectedIds,
                                        selectedDriver  : selectedDriver,
                                        _token: $('meta[name="csrf-token"]').attr('content') // CSRF token
                                    },
                                    success: function (response) {
                                        console.log(response);
                                        if (response.success) {
                                            toastr.success(response.message);
                                            setTimeout(function () {
                                                location.reload();
                                            }, 2000);
                                        } else {
                                            toastr.error('Something went wrong!');
                                        }
                                    },
                                    error: function (xhr, status, error) {
                                        console.error('Error:', error);
                                        toastr.error('Something went wrong!');
                                    }
                                });
                            } else {
                                toastr.error('You have canceled the status update action.');
                            }
        });

        var table = $('#datatable').DataTable({
            dom: 'Bfrtip',
            pageLength: 10,
            buttons: [

                @can('Demo Excel')
                {
                    text: '<img src="{{asset('admin')}}/img/xls.png" class="iconbt img-fluid" > Demo Excel',  // Adding an icon for Demo Excel button
                    className: 'btn-export',  // Custom class for Demo Excel button
                    action: function(e, dt, node, config) {
                        window.location.href = "{{ route('download-demo-excel1') }}";  // Redirect to demo Excel download
                    }
                },
                @endcan
                @can('Import')
                {
                    text: '<img src="{{asset('admin')}}/img/import.png" class="iconbt img-fluid" > Import',  // Adding an icon for Import button
                    className: 'btn-export',  // Custom class for Import button
                    action: function(e, dt, node, config) {
                        window.location.href = "{{ route('manage-order-import') }}";  // Redirect to import page
                    }
                },
                @endcan
                {
                    extend: 'excelHtml5',
                    text: '<img src="{{asset('admin')}}/img/export.png" class="iconbt img-fluid" alt="export icon"> Export',  // Adding upload icon and "Export" text
                    className: 'btn-export',  // Custom class for styling the button
                    exportOptions: {
                        // Ensure all rows are exported (not just visible ones)
                        columns: ':visible',
                        format: {
                            body: function (data, row, column, node) {
                                // Use jQuery to remove span elements with 'mobileShow' class
                                var strippedData = $('<div>').html(data).find('.mobileShow').remove().end().text();
                                return strippedData.trim(); // Trim extra spaces
                            }
                        },
                        columns: ':not(:last-child)'
                    }
                },

                
                

                @can('Manage Order Create')
                {
                    text: '<img src="{{asset('admin')}}/img/plus-icon.png" class="iconbt img-fluid" alt="plus icon"> Add New',  // Adding a plus icon with "Add Order" text
                    className: 'btn-add-order greenBtn',  // Custom class for the button
                    action: function(e, dt, node, config) {
                        window.location.href = "{{ route('manage-order-create') }}";  // Redirect to the order creation route
                    }
                },
                @endcan
                // @if(Auth::user()->getRoleNames()[0] == 'OBS Warehouse team')
                //     {
                //         text: 'Submit',
                //         className: 'btn btn-info subMtBtn',
                //         action: function(e, dt, node, config) {
                //             let selectedIds = [];

                //             let selectedDriver = document.getElementById('assign_driver').value;
                //             console.log(selectedDriver); // This will print the selected value
                            
                //             // Collect all checked checkboxes with name="selectedId[]"
                //             document.querySelectorAll('input[name="selectedId[]"]:checked').forEach(function (checkbox) {
                //                 selectedIds.push(checkbox.value);
                //             });

                //             if (selectedIds.length === 0) {
                //                 toastr.error('Please Select Orders That Are  Ready for Dispatch .');
                //                 return;
                //             }
                //             if (!selectedDriver) {
                //                 toastr.error('Please select a driver');
                //                 return;
                //             }

                //             let confirmation = confirm(`Are you sure you want to change the status of ${selectedIds.length} selected Orders?`);

                //             if (confirmation) {
                //                 $.ajax({
                //                     url: '/update-selected-ids',
                //                     method: 'POST',
                //                     data: {
                //                         orderId: selectedIds,
                //                         selectedDriver  : selectedDriver,
                //                         _token: $('meta[name="csrf-token"]').attr('content') // CSRF token
                //                     },
                //                     success: function (response) {
                //                         console.log(response);
                //                         if (response.success) {
                //                             toastr.success(response.message);
                //                             setTimeout(function () {
                //                                 location.reload();
                //                             }, 2000);
                //                         } else {
                //                             toastr.error('Something went wrong!');
                //                         }
                //                     },
                //                     error: function (xhr, status, error) {
                //                         console.error('Error:', error);
                //                         toastr.error('Something went wrong!');
                //                     }
                //                 });
                //             } else {
                //                 toastr.error('You have canceled the status update action.');
                //             }
                //         }
                //     },
                //     @endif
                    // @if(Auth::user()->getRoleNames()[0] == 'Dispatch Team')
                    // {
                    //     text: 'Submit',
                    //     className: 'btn btn-info',
                    //     attr: {
                    //             type: 'submit'
                    //         }
                    //     // action: function(e, dt, node, config) {
                    //     //     let selectedIds = [];
                    //     //     // Collect all checked checkboxes with name="selectedId[]"
                    //     //     document.querySelectorAll('input[name="selectedId[]"]:checked').forEach(function (checkbox) {
                    //     //         selectedIds.push(checkbox.value);
                    //     //     });

                    //     //     if (selectedIds.length === 0) {
                    //     //         toastr.error('Please select orders');
                    //     //         return;
                    //     //     }

                    //     //     let confirmation = confirm(`Are you sure you want to change the status of ${selectedIds.length} selected Orders?`);

                    //     //     if (confirmation) {
                    //     //         $.ajax({
                    //     //             url: '/pdf-selected-ids',
                    //     //             method: 'POST',
                    //     //             data: {
                    //     //                 orderId: selectedIds,
                    //     //                 _token: $('meta[name="csrf-token"]').attr('content') // CSRF token
                    //     //             },
                    //     //             success: function (response) {
                    //     //                 console.log(response);
                    //     //                 if (response.success) {
                    //     //                     toastr.success(response.message);
                    //     //                     setTimeout(function () {
                    //     //                         location.reload();
                    //     //                     }, 2000);
                    //     //                 } else {
                    //     //                     toastr.error('Something went wrong!');
                    //     //                 }
                    //     //             },
                    //     //             error: function (xhr, status, error) {
                    //     //                 console.error('Error:', error);
                    //     //                 toastr.error('Something went wrong!');
                    //     //             }
                    //     //         });
                    //     //     } else {
                    //     //         toastr.error('You have canceled the status update action.');
                    //     //     }
                    //     // }
                    // },

                    // @endif

            
            ],
            language: {
                search: " ",  // Hide default 'Search' label
                searchPlaceholder: "Search"  // Placeholder for the search box
            }
        });
    });
</script>


<script>
    const scrollContainer = document.querySelector('.scroll-container');

let isDown = false;
let startX;
let scrollLeft;

scrollContainer.addEventListener('mousedown', (e) => {
  isDown = true;
  scrollContainer.classList.add('active');
  startX = e.pageX - scrollContainer.offsetLeft;
  scrollLeft = scrollContainer.scrollLeft;
});

scrollContainer.addEventListener('mouseleave', () => {
  isDown = false;
  scrollContainer.classList.remove('active');
});

scrollContainer.addEventListener('mouseup', () => {
  isDown = false;
  scrollContainer.classList.remove('active');
});

scrollContainer.addEventListener('mousemove', (e) => {
  if (!isDown) return;
  e.preventDefault();
  const x = e.pageX - scrollContainer.offsetLeft;
  const walk = (x - startX) * 2; // The number '2' adjusts the scroll speed
  scrollContainer.scrollLeft = scrollLeft - walk;
});

</script>

@endsection 
