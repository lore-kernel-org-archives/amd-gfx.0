Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D973606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AyuPLEHq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A505810EDC8;
	Tue, 15 Dec 2026 21:04:52 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013018.outbound.protection.outlook.com
 [40.93.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B9CE10EDC8
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:04:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bo2wJavzx7KUuGP/VSGwp5MhPu/0Av1ZttWc6HZMOO5IYi5C6glpefY1odrhl8qShJvleSIcI6WZfgIVyAEnWPzmp2BYc8Ndrm4/rPoipq2sO7Rbaa97zUgwWXbCVW+kCMYEtEcWttQAumyY/xPj0qOaOQn+iket16TKKuH3U8bwH8OYDI0/Q6yT2bhywye9EVb+zT2I8sMM3J30wXWAllPMxvpOb+0sXm7rbo+Puj31yEfKHg1r1WEt+4nSdS5bAUKaHgKVpNkDx3eKqlglmSPANvCDTU5TUIn/iZxzUR8x+q1mxiCbdFl98xfCzw5osqkP4VXVPPWNuWN4em0hjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bEt5tMzH2AsoCJCackeHqc5cC72Mxo0Fu96COPa1xzI=;
 b=RroFMoyRnRvEr8aY88ZRn6ZSgzQYgnGH5gUrk8TIqeoWU6kkdgQsUDR+ahuySWLXSKjA9MVm4AzPMNTDbhfTnuPg+B6ZqsXkqozQE73tDV08w0guFhJp/DrUAbQG57H6/aVHNWnWinlj+uc6jxbEXHVBKdZCgqH940a6jwncmuCXr+A2xdySzcWPD4f9ztVZRdE54bTE+8LyavPSve99kpx33KEZa9rPgy8O8rmKsa029L0KNu49CQAjZKJTnjR/82J7x4mQWVtPxEcymMfSeJiIBgO6cPEEIHOJ+Ll9RQ71glC0nqjtKn4Klq3IkeXAmtfxZ+FTf2U5sz71MfRY4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bEt5tMzH2AsoCJCackeHqc5cC72Mxo0Fu96COPa1xzI=;
 b=AyuPLEHqoj0W0G3jz7IQYLkDbnxvABZ6dp2esJW5u4S00eQm1iF2VSWiD8piTRSA2gkT+sB8OSviHTMB0hw60xNsUU3BBD4Lz9/sb9oDpgLcnqsAGfuSPUIclKckSBBA5/Zhd0Ea7D4SzZvVII15UwiUEw1HCh6IxBgOFwlTaC0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by IA1PR12MB8310.namprd12.prod.outlook.com (2603:10b6:208:3ff::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:04:42 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 21:04:42 +0000
Content-Type: multipart/alternative;
 boundary="------------e91ET6jD1Cd0yd0EBLJeUIM0"
Message-ID: <65e9fbe7-a3e0-4c0f-b5c4-2f98778df7ff@amd.com>
Date: Tue, 15 Dec 2026 16:04:40 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: Reject write faults on GPU read-only SVM
 ranges
To: Siwei He <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Amir.Shetaia@amd.com, Mukul.Joshi@amd.com
References: <20261215205003.2256447-1-siwei.he@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261215205003.2256447-1-siwei.he@amd.com>
X-ClientProxiedBy: YQZPR01CA0101.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:83::20) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|IA1PR12MB8310:EE_
X-MS-Office365-Filtering-Correlation-Id: 818f9784-2484-466f-631f-08df5aef0a2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|8096899003|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: pKA62WahCNP7hT9Ty1Zko54v/dsy+s0hN6Fi03xeDwTkTuQ2cK+Z3uAYTAVkA1YDAZ5f0dTu7BdC2i+Kb4+IQR0QzFI1t9bjMhMlZFg72db7g4smorSUx2O4vXmrd4XX2arkLY8R4k8HeLxmLqY5/UpkTFwRwB+APfC2fv6sM581ofo2HH5OqiTvK+cXGN58QIWp6a9cRjFWLL6iWJBe1z1Yg3T97mc40c99MyVIF+qZFxQJxgtrKaErZCSfM347OglsHcmXD6LSzxAg/NZWDH602K3IAOUNTdys132Hef95csG6izh9dTMum7Xp7KsiHAWn//Nw4k0+CKm8GSzrGjPXcmbVmyZm4udIsWzSw1GVp0HMYOmRZ9aVEIiaYxDleFHxUPUeJsngv5tpFPGayBbBGM+4tlwPQqeKJp63LwkNmhyd8l9JxO6WBl8wE6kq9TcWFadaF1c5cKDyyr3GxveUYZxLw+N7jyILt6R0qKy0ReDT9CBqCViyXj1H6qJ29IX/7C8DTv2GQPdQyFzGVhjLA+BLSHFvAR4Qq+KblE9chJcMrpdKwDcP9KbsxrCryN8WQoRUZKDCJiUQkjiJrVR1spakMkVnHByUcvWaLGqnD/yFKWQl2Eeo1p3ufZkGn37ZlJHcuNNgIbTHDuaITu0G4s3Z3dftSg3ixkIo2TY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(8096899003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ekpaQzlaYy9qQ0ljeWliN00rVEdYNHhBckZMWS9pYmlkZkMycGp2M25aTUJ4?=
 =?utf-8?B?eHMvbU9oYzlVOHNRUzVyeFhBRkFDUURxMjBGajdWS2I0a0I4NDJ1RWFTSGlL?=
 =?utf-8?B?Rm96cmxCd21JUTFyYkZOdGZMTUdaRmdFbTRKbnFUSGt2elVPNFpSSjB2Yi9z?=
 =?utf-8?B?TXp3a3R5VmhhSndoTnBwK0M3VjlwQXZxWFhGcGpSNlpXdll1SzR5OVhqUXZX?=
 =?utf-8?B?N1UyS3N4ZEFXVERwbzJVTUhWcGU1L1ZFVWJjL2VBa0dENzVUNCs4RVRFWkdU?=
 =?utf-8?B?bkY5NnlabkFLWXFweUlKRDh2d1psU3FQMEllcGE5elZOYnpnaVJPQTJ4Z2Ju?=
 =?utf-8?B?eVlHRnV2TzZCUWdpcU1GZDFYNTJQV1lJWFpvQVpLTUhsdkRSUzFVVHQ0RWMz?=
 =?utf-8?B?M0llSkFiakJtaTNjcHhJcFNzOEdBeWxNamJ0bVdiSWhXVWVRQ1hCNTNTT2RT?=
 =?utf-8?B?UzRIZVA4WVhCY05SNkF0ZVhZRDRNUktpRTc1dDMxUG5ialYwbDhtc0FlajNF?=
 =?utf-8?B?WkNTblhBdEZnSXI5OGU0RUkreUJLajc4c3krTjdzOHArc2MvazI4Q3dwbkpu?=
 =?utf-8?B?aFBVMG1mRWlCaGlIS01oNjdaMXUybnVzeThLSFEycHVYUXhETllhV0phRzlE?=
 =?utf-8?B?UldRK01DWmx3MnVxMTVoeXRZcUt0clhCUXpzMmJGdXd0bS9QVEFFZkMrM1dQ?=
 =?utf-8?B?MkRtSmh5ZDV6NkFIeGMvT0dmU3RYTCs2YndsaUMrMGdVZThoWFhoZU9ITm9s?=
 =?utf-8?B?ZThjNUdETkRvYVRmSzgrYzlzdWRscjBXanUyVlFKblQvb0FtSzAwVFJKc0tx?=
 =?utf-8?B?NTUxL1BOTWtBTlZJb0JFMUt3T2VObjNybm9mUCt2TTF0WVBwdU54TGNiQlhq?=
 =?utf-8?B?Yk1oQ0pWNUlMc2RmSSsyODViUlFWcXpyd1k3c1VqQWVIYWR1MFdFaU8yU3hx?=
 =?utf-8?B?cG5NMjQ2UzFNdVA1T2RnS1hzK2dJMHpYTjRhM3NsYmxvL3VLdGRicENsZXl5?=
 =?utf-8?B?Q3FXb2RydGRsMEhpRVl2TU1JVUIwbHozVW9YRGFZdllyQWdlQ3ZiUS9lVHZh?=
 =?utf-8?B?M3VVNGRUS0JVRSt0UytxUmJ6aGhKdEpiWUxZeWJRWVZRNitFOStqenR2dFN5?=
 =?utf-8?B?YUFVYjJiOTlxWmRJM0lUSEU0R1FCNEo2K2xaMm1TdVJxR1ZFS0ZPTTcxVWJF?=
 =?utf-8?B?Uk5CWHdaeEZHdFcrTmZBajRvRUdxSE1odHJsU09Ud2JyV09LZ3o2VDNRZnJH?=
 =?utf-8?B?aWlxUHQxWWg2QWVONGl5MnRTYnBOM2xkMkN4RWFEQm1KNVdBY0tsOFFRSVk5?=
 =?utf-8?B?ZGJvdkdVMzI3Vkd2azl0Z1JYemdsM1NPSlB2dGMwb3I3NWlSYWpxYjdKZFdt?=
 =?utf-8?B?Ry9qSHhmMW41b0h3Yy9rdUxxMTdHUFNzdG9Renk5Wkh5WUx0aXVHN1psOFRD?=
 =?utf-8?B?dXJ6WERIWVZnSjFPSDB1MFU0THFkMHhqYnJuc3RCTndpT0Q4OGw1enYvUlAr?=
 =?utf-8?B?SE9lNXNHRlZyOE1hWk5mQzFGRGRENkJKOXBSczFQUTd0b1pFQXFBSnIwUmE2?=
 =?utf-8?B?c1Z0OWlHd3ByK1dkeTl5RkVqMlA4M0Fud3daWFovRkxHWGxNeTZPd09CRWZh?=
 =?utf-8?B?bytiaEZudzhDcUVYMy9UQVNrZGRGMG5pMzYvYi9MeHJwL3VMSmV4blllWkJE?=
 =?utf-8?B?bC83SnZYWk40YkRrcE5QNW9URmVRTE1taHFJTWc5VzFmN3JUdnpGajJ4ME56?=
 =?utf-8?B?K0tkV0RZWk9FcjRXT2UvWi9lcVFoNmJSU2VIQkxDcHJORnN6cDBRRDFNKzg0?=
 =?utf-8?B?Y3N4b2QxWHlEc3RCWk90ODJrTEdObHpOaWlKR3ZiTWVwbERRTGZyVEdHTDQw?=
 =?utf-8?B?SVBJckZCZHNOcGpDWnRpNzI5eGlrR3JHMm5aL0FXTmRhWDhmTlNkU2V3MFZv?=
 =?utf-8?B?N0ZxNkVnbHBNQVVOa25mSDVYRTRaQlpKYlNISVluSXhGTEduS084bjJTOEVB?=
 =?utf-8?B?VGVVVHdkZkQ2dXkvNHFKNFpVd0s0ZWZvd0d6eVlWRXk0QzdyUVpyVXJKT29H?=
 =?utf-8?B?V0FnUyt1cFJLRUptLzZWZ29aZHlPZlV4dzdMNDFiVGlHeWJNdjBpM2VIU0lZ?=
 =?utf-8?B?ekprQUQ0aVNsQ2VaTXNDR0ErektVODNqRTVvTWVFaDJ0dHlNVC8rTUgzNVZh?=
 =?utf-8?B?dWxFREFmVGVCZytmemVlcExzTjJWS2hFcWV0Q2Z3aEFjMjArWkhVT2tIdzhi?=
 =?utf-8?B?ZG1vaDZTYVJtSWtSOVF5NGhqaVFNTFZJVktLczdFN0RrN0ppUmhabTJNSmRS?=
 =?utf-8?Q?MQlyVEl8+0GD+IiOEr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 818f9784-2484-466f-631f-08df5aef0a2d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:04:42.5628 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S1kcwY4hY2Wrzdt41B0cNHbfY772VMrVF+5cRRvosP8pFJD4jJd9H/noMfa+y8i8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8310
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------e91ET6jD1Cd0yd0EBLJeUIM0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-15 15:50, Siwei He wrote:
> svm_range_restore_pages() checks CPU VMA permissions to determine
> whether a GPU page fault is recoverable, but does not account for
> KFD_IOCTL_SVM_FLAG_GPU_RO.
>
> When the CPU VMA is writable but the SVM range is GPU read-only,
> a GPU write fault is incorrectly considered recoverable. KFD
> reinstalls the same read-only PTE and reports successful recovery,
> causing the GPU to retry the write indefinitely.
>
> Reject write faults on GPU read-only SVM ranges with -EPERM to
> allow the existing non-recoverable fault handling path to report
> the memory exception.
>
> Signed-off-by: Siwei He<siwei.he@amd.com>
Mapping a CPU read/write VMA as read-only on the GPU is a valid use case 
that we seem to have missed in our testing. Thanks for catching this.

Reviewed-by: Philip Yang <philip.yang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 11 ++++++++---
>   1 file changed, 8 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index fe4e33e06a6a..d0bd3235231b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -3144,12 +3144,17 @@ svm_range_count_fault(struct kfd_node *node, struct kfd_process *p,
>   }
>   
>   static bool
> -svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
> +svm_fault_allowed(struct vm_area_struct *vma, struct svm_range *prange,
> +		  bool write_fault)
>   {
>   	unsigned long requested = VM_READ;
>   
> -	if (write_fault)
> +	if (write_fault) {
> +		if (prange->flags & KFD_IOCTL_SVM_FLAG_GPU_RO)
> +			return false;
> +
>   		requested |= VM_WRITE;
> +	}
>   
>   	pr_debug("requested 0x%lx, vma permission flags 0x%lx\n", requested,
>   		vma->vm_flags);
> @@ -3303,7 +3308,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
>   		goto out_unlock_range;
>   	}
>   
> -	if (!svm_fault_allowed(vma, write_fault)) {
> +	if (!svm_fault_allowed(vma, prange, write_fault)) {
>   		pr_debug("fault addr 0x%llx no %s permission\n", addr,
>   			write_fault ? "write" : "read");
>   		r = -EPERM;

--------------e91ET6jD1Cd0yd0EBLJeUIM0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-15 15:50, Siwei He wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261215205003.2256447-1-siwei.he@amd.com">
      <pre wrap="" class="moz-quote-pre">svm_range_restore_pages() checks CPU VMA permissions to determine
whether a GPU page fault is recoverable, but does not account for
KFD_IOCTL_SVM_FLAG_GPU_RO.

When the CPU VMA is writable but the SVM range is GPU read-only,
a GPU write fault is incorrectly considered recoverable. KFD
reinstalls the same read-only PTE and reports successful recovery,
causing the GPU to retry the write indefinitely.

Reject write faults on GPU read-only SVM ranges with -EPERM to
allow the existing non-recoverable fault handling path to report
the memory exception.

Signed-off-by: Siwei He <a class="moz-txt-link-rfc2396E" href="mailto:siwei.he@amd.com">&lt;siwei.he@amd.com&gt;</a></pre>
    </blockquote>
    Mapping a CPU read/write VMA as read-only on the GPU is a valid use
    case that we seem to have missed in our testing. Thanks for catching
    this.<br>
    <br>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a>
    <blockquote type="cite" cite="mid:20261215205003.2256447-1-siwei.he@amd.com">
      <pre wrap="" class="moz-quote-pre">
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6a..d0bd3235231b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3144,12 +3144,17 @@ svm_range_count_fault(struct kfd_node *node, struct kfd_process *p,
 }
 
 static bool
-svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
+svm_fault_allowed(struct vm_area_struct *vma, struct svm_range *prange,
+		  bool write_fault)
 {
 	unsigned long requested = VM_READ;
 
-	if (write_fault)
+	if (write_fault) {
+		if (prange-&gt;flags &amp; KFD_IOCTL_SVM_FLAG_GPU_RO)
+			return false;
+
 		requested |= VM_WRITE;
+	}
 
 	pr_debug(&quot;requested 0x%lx, vma permission flags 0x%lx\n&quot;, requested,
 		vma-&gt;vm_flags);
@@ -3303,7 +3308,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 		goto out_unlock_range;
 	}
 
-	if (!svm_fault_allowed(vma, write_fault)) {
+	if (!svm_fault_allowed(vma, prange, write_fault)) {
 		pr_debug(&quot;fault addr 0x%llx no %s permission\n&quot;, addr,
 			write_fault ? &quot;write&quot; : &quot;read&quot;);
 		r = -EPERM;
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------e91ET6jD1Cd0yd0EBLJeUIM0--
