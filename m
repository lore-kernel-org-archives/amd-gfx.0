Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DD6606A32F
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 21:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tVLbCxK7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2946F10E65B;
	Tue,  8 Dec 2026 21:17:02 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010068.outbound.protection.outlook.com [52.101.46.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1FAE10FE55
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 21:16:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ngQMo4RBdnAwVk615FeRkxALxbpeyABmJ8nj42O9wFsiSr3ftQDNNLQTs1aYe3DKTCTB+dlVZB5k7uRSbyJ5KrJ69FHGUOYsAutulJ6ob9vU3XILPB/jivoYUbFfMiqJXpNuz4cXVJHeoqYIHACnkiIiMpXYAtFM3+SKNgcLoQgUvPHqsDnpueLDjG2bkLmyN1/uRvFKcAXr+II7ydir2ZBxrqY5nxFsEFmS3D5aJ9V7u4HvWYwhBpISMfGfoQj5HEyVoubspM1FJhWdNdCgocG4sqCNAb07ZYQjwiI2sRdKy5l8j4JgxeaJ5vt67Xl6shVaLNJkL3ZM+MdUHkdkdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dw3IeB5wemdRJad/8LCcmP/Qbcr6dLl4YW/UWzWORQ4=;
 b=YIQg37vzo0J3U0RBYOOUiNjB+CUgXxfZtSnGfGqN7gePYG02VOwGOT4yGoiN7kZKF6AVjujrAG0LugRsbQS2gnstxoLpLdkCpYWPjxGNWnGZ7W63NgD3+nnXNKxVPq+LihTA4+3Yk2ruFY1otVYakK0zDLlZ0HrwyzGRb+WD2fpY30/MPL8wA5TDTs6Pr0kywz1w2xwttucHzu8SBJNi/9oKuhj4y78bJrKOq50wUsjBtviilmsW7KDOZxV553s8EqGXUzldFV6OCsbmRcGMijubcV+g2HYxKGRJQgHSadGz1wekhuN8RsDZI4326UoT73KDzCvfv/Myt1jB+I7B3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dw3IeB5wemdRJad/8LCcmP/Qbcr6dLl4YW/UWzWORQ4=;
 b=tVLbCxK7IDphERzyNOdozfjUe8lvweqySosLsQjUywauMjRAue5RFy/HaOuLK4CgTDliZADWSpARIwuKtl3RKsxsyOftso4IYJ38hFAxpURvoyVyXPCzZotupQDLMLIWldzTJjjz8DFihPlL8FiLCj+Jed6PQZk0RclOfAvO5SA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by MN2PR12MB4302.namprd12.prod.outlook.com
 (2603:10b6:208:1de::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:16:51 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 21:16:51 +0000
Message-ID: <d2837d44-ec86-4a3b-9137-0d59e6fa6118@amd.com>
Date: Tue, 8 Dec 2026 16:16:49 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdkfd: ratelimit doorbell_bo errors
To: amd-gfx@lists.freedesktop.org
References: <20261207211216.3030677-1-Harish.Kasiviswanathan@amd.com>
Content-Language: en-CA
From: Mukul Joshi <mukul.joshi@amd.com>
In-Reply-To: <20261207211216.3030677-1-Harish.Kasiviswanathan@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT1PR01CA0053.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2e::22) To PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PHXPR12MB999256:EE_|MN2PR12MB4302:EE_
X-MS-Office365-Filtering-Correlation-Id: e356cb36-f47a-4fc3-0563-08df557093e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: 9CzEiGNNofad7H7TkurVd4lylmBlOgGMZ+7ttdWamjLQwJ5VB8Q+7xORNS1Qpj62lUlw4cgXwIVpth4nO4X5iQD3Byln7f78xd2yL1ph2OtZDl9LHOdcBi6eDBCW+D68KkqdPDqluoOejM2usTg8QKnjrBGhATjVyL6hJceDxu93RhpjiPaZUY4dWNn1q0nk89yQLIrSLgJCtfIDqNsEUG6bSu/u/OLWWQ8LswE5/fPF24l4QtpDvfacO5MQ02JBX4yMr5iWcqKLinemo3Hk8u1b1sxHujjOwtD3dYr+U82Dbt7yjbEmKkls7Mv62/Lr5ZjzZalsHx7yYee063ZPcIiF4KKCk/bY5Dbt/fO73r6b/yeulkwCB5/4++2F9Uw7kmhM6nj8TdyAH4l5kSguErv/VKEyRNtj/wchZaTSAZzCmAYeg258maDogLLNJZd4unwKag1gSYhlVXdXGhDiq4x3x5SWz69q2lSpHak0Ketp8PlxQ3/ASXFxkwEp20wIFou1naxk9FQWAYmzaRZexj4E5vvA9R0CmLv3O4daT/bqn3Dgut/YqR7bL8ijNOs2U0vQ2tmf88PmUeQC49YV+e0wDn4YkFb2rGpx490XQM3xUSSYfV0b4d7jNzAivkEjWNbFJd5R0SMrkUcPqj+xsHxmX7p89MPZ3ulXBRD/AvM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WExXMHN1TjdsVTE4a0pLanQ5amJCaGpMR28zbFArNy9oMkV6WjJVckt5cmFW?=
 =?utf-8?B?c0tOT3Z2ZEpXOUpoR2I0YTBlbm13L1N0bUxBdyttTlVaamdnME5ZT1VEMUFI?=
 =?utf-8?B?dWxzYjBlVjlRbVdkR2ZMb3NNb0FWZnFhdjFYQlIwNmNQbHlFMTluU3VSNGRa?=
 =?utf-8?B?MklWdFc5MnQ2clorbERRYThJb1hyaE1VelY3K3BSdmY0emRxYjNYcHNTT1Ez?=
 =?utf-8?B?aVZaL1hqQWJ0Q3RhaU5DamNGajgvdm9JV1ZYNjQ2ZmFncjBRVDVrMjZGZUtp?=
 =?utf-8?B?ZURodG1EUmp5dUdqT2VoUDRqbThQNDhvdlpyaDdPNUVMNkVqN3VjdmtEMWJ3?=
 =?utf-8?B?Mmd0Z3ZEbEZnSDBERHdjSUhjWmN2RkMrT3pmd1NTY3hXaG9ObzFXUVVMMTVN?=
 =?utf-8?B?VVhXeXU3UVpCR0x1M0pNZHQzOUd1WWh2TUh4SG1oVmViMzJPa05EZnFhTWJN?=
 =?utf-8?B?Sjg3dFRrOUpMNVU0SGR6NDY0YUxxTlpHbXBzNE5BVE41b0hmTzFCNkhHL2t1?=
 =?utf-8?B?bnRUL1A4YXpYNk5DSTM2TmNQaHVsWHcrWmwzeGxZMUl4YU42Nlh1enlaWWY2?=
 =?utf-8?B?eUcvQzRMQWVBbWxXc0pjK2dpMlFrNytDWkJYZlRhRkQrRURna3BlZ1lmb2xn?=
 =?utf-8?B?amdWcU5VYkZ3S2JJOHVmSVpHZW93bkxEb0V4TDNzQm1OZ2hWWUd4Q0xncVNK?=
 =?utf-8?B?MzlESTJ0eS9FTTdNaEV6SFVVNzVQM1VRcDFXeVRQNHVZL2FYNkZZMHFINkhH?=
 =?utf-8?B?UDFsN0NSRkFvSitpTnZ5UDZ2ZUVYdVl1MzdsQzRYeE9yTUFQNmh0SzF0ajRa?=
 =?utf-8?B?M1U3R2htYXF0OFBCZFNQVjZpT0htV0VkTjM4TlhEQTNBMy9MRGpmbHdsU29y?=
 =?utf-8?B?YkU3azMrS2NuVzdpWitRSHJGQW5hZitMQ0hmWmZ4SkZxNXRqUTRZM2pBeTJE?=
 =?utf-8?B?amFzTlZUK3VqOGd5LytxTEdVUFRVN0VPUWNwenRDZzVNWnBGcWt6cmlxWXBE?=
 =?utf-8?B?ckRPKzhIc29ob0RGNk16ei9aNmUvcGU1MUk3clBreFBNRUZNd2MwSFBvS1Ft?=
 =?utf-8?B?N0w0VDZ5cTlHbXNTbzZmOENrRnNQbnJQZWo2VHZnK0hkSEFrcE1hak5WRm5a?=
 =?utf-8?B?TUY2dUt3eGdOSkZBdUxJVW5VZ1NobnR5cWdUa1dwdDZzTm1QZWlqeHZ6OGtK?=
 =?utf-8?B?SDR6M3h4SlhmL1ZOdFhCdnBicGVKUWcwSVhpcUFtNW55cEdlbVYwQkRRRERy?=
 =?utf-8?B?M3hwUEpaVWhtZGtoYkRkdW1TZzVJYytIdnNhOUFlNGlyYmlwY3pxSE1KK0dn?=
 =?utf-8?B?dm5BUmpGSnFOcWpIK3BUeDYycDNud1lZZnBEMHpkMi9qUzNSSkNqOHAxb0E0?=
 =?utf-8?B?TFgrem01SUptMFBwWmVqWXJwKzZqZXdyNkFpVlBwOExwWTBNNHZOVm1VTHFu?=
 =?utf-8?B?VTdOTVl2SFRwd1BIdU4ya3pXbUtXZmMvTFVGMFlwMnJRRFdTY0Z6ZnNZL21S?=
 =?utf-8?B?UFE1akFGNXVGa2ROMUUrNzRHeU5tOWVwVi9xREYzS1lrTld2WTBMVSthRW1G?=
 =?utf-8?B?YjhDcTVIVktDY3U0UjRvaE1pQ3dHTU5Vd1VqY0hhYnlhTHZHVHBxOERUVW9P?=
 =?utf-8?B?ZkN5eXRscnd1Nm8xMFR5N1Y0OWN0YlU1clhXTWVMOVB6TWxxZHZ5OWhFcjFH?=
 =?utf-8?B?TmI5bFNUR0ZQcFFjRFM1V2hEOE5uRk9ucDZ3eDN0dVZZSzg0NGJsT1JYSjVP?=
 =?utf-8?B?V3NDMWlHb3lxK25YVVVzaXV3VGlDMmRmWXl6VmgyZ0RiQ0xDTEpmTzJqSVRp?=
 =?utf-8?B?QkJSek1Jb09YZWs3ZmVsV2JCUndsaFU0Ym9wek8ybTRuT0VWdStaYmZ4dkJC?=
 =?utf-8?B?YjZ1SU1qVExER1VaTzJoZ1QrQ0s1UnN6dHJOSmFtaElaMEZhRjZJMnhaNURn?=
 =?utf-8?B?ZEI4bG5ETklNRU5xT2FKZkhETVI2RGFJYklEN3NjVFMxNktYaHJkczl4ZVFU?=
 =?utf-8?B?VGtBQWE4ZjhqbmJHcmZyV0MzcTNabVRYbVB3Tm9Sem9qYWdkYlFsbTQvVkJ2?=
 =?utf-8?B?bys3c2xtL1EyNGdmK1ExSVJ0YlEvRnprSmhsZ09vNVBjaHhnTFYzWnliTi9Y?=
 =?utf-8?B?Ny9kZk9HUEx6TkFkekRaTm1ra3VPRkV1ZHV5ckJ0cTlNbXFJd0pxL2llQVRu?=
 =?utf-8?B?d09zQlNVcExlc2tQcUNuZHkyTzNIQmlCZ25zTm1RWlU3aktTYUlpSVJ5NzZo?=
 =?utf-8?B?UmtJOVJDSzJIODFmT1lxQXFpVlF4Rm9zdFgxZFF6UHBwRXJnU2x3SmtiRTM2?=
 =?utf-8?B?cmUyZ2EzMmZEYTdycWFnRXVDZGtOV2M3dzFwZDl1cE1CS1lHZU1UUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e356cb36-f47a-4fc3-0563-08df557093e6
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:16:51.6647 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ev2UNci9Toe0fa6Udn23vEOhjfZpdtl0zZjd67JYzmCtYEjbuiKAKaendiWXhOW18o/px8UJECmvDujvRoyy8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4302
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/7/2026 4:12 PM, Harish Kasiviswanathan wrote:
> User space can launch way more processes than doorbell range can
> support. Don't flood the kernel log because of this.
>
> v2: Make amdgpu_bo_create failure also ratelimited
>
> Signed-off-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>

Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>


> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.c | 4 ++--
>  drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c  | 4 +++-
>  2 files changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> index c1b5a4019077..16267d1b83c5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
> @@ -294,8 +294,8 @@ int amdgpu_bo_create_reserved(struct amdgpu_device *adev,
>  	if (!*bo_ptr) {
>  		r = amdgpu_bo_create(adev, &bp, bo_ptr);
>  		if (r) {
> -			dev_err(adev->dev, "(%d) failed to allocate kernel bo\n",
> -				r);
> +			dev_err_ratelimited(adev->dev,
> +				"(%d) failed to allocate kernel bo\n", r);
>  			return r;
>  		}
>  		free = true;
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
> index 6af268a031f2..d0c5c741d77a 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
> @@ -288,7 +288,9 @@ int kfd_alloc_process_doorbells(struct kfd_dev *kfd, struct kfd_process_device *
>  				    NULL,
>  				    NULL);
>  	if (r) {
> -		DRM_ERROR("Failed to allocate process doorbells\n");
> +		dev_err_ratelimited(kfd->adev->dev,
> +				    "Failed to allocate process doorbells for pid %d (%d)\n",
> +				    pdd->process->lead_thread->pid, r);
>  		goto err;
>  	}
>  
