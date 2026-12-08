Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCFB606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 04:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tGFDTN0M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6D5C10E446;
	Tue,  8 Dec 2026 04:41:35 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C1FD10E344
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 04:41:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PA2pIxV5vbHwIUdJcQZTIPol1zqsIZYU0YsTUMdh5CA+ugcLZmvilGUQoYkfOYrCoyr8Sb6qF2SHDgoQf2q2YQ+8XGgQfIk1ir8Z7OXJ4fFVBh+BzFmL5zzz1pGAozIymXDj4SvkxtHwpjSEqURCaMWYU8fmLUGC9SUfEn3NFFD1eT8aOm9zTXasZFa/v9QWwC6ctJuA6g87vtijtT+FAhUnU6Xo3x/E79XFyLhhgLrHR3020rPQTGNSrwVRp41TXVR734vLbb+LBeA+POfAxxqQHnroAhP2ylGJu4uwhXc2xxNbod8hJFF8rasJyuu8rkH1NnOHXXY7NGt1ekiLnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0VVTZYaXgkTaC42VkP67WM6SmRxoCRxKWABmlOqVYKA=;
 b=l6xTRmF90Pk+FWE8cPEMNnEuYJSwm+3/p5XmUujCRw2gVDFlCmAgiqHxDUF+xPVrUk32toHUPdFYD7aUmUntpP620pL/as96L1yJHNJyPT9SrM+SAOaGWY6bZzHC15+Hs8VhPFiWBDWuo+3tpy4DLhegb3mTsGg5KyPDtclPeSHjOa+uhAazI/yzR8SYSvoZFPmBNf9cmNpAt1ECRRbNwAYue1H3a3ZCrh37ZPlG9RDB+HeEn2agiSqDqc0s82nO1vg9pCA84JoNZ516OLhHf6EI63mV1PE4woysMphmCufQJNcObyTCpUdRz0YBf6AAxG+69oW4u25BDIHP+lDnFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0VVTZYaXgkTaC42VkP67WM6SmRxoCRxKWABmlOqVYKA=;
 b=tGFDTN0MSGzE6IjcW0Dfnc8w+YzwTz5Ri1NY/bXmwA0SofV7GiTiYSLO++C2QfY8ddc3Rmj2PL6R4MXpCOAnj66y/an/Jqpe1qgyuQODYvKWozeRwWGk9t/7m/cUin+2NGgxrfKcCwbxInlJqxbNIQ2N87ARfyGBIL978IHd5TU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA1PR12MB6556.namprd12.prod.outlook.com (2603:10b6:208:3a0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:41:26 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 04:41:25 +0000
Message-ID: <22e7bc57-ac0a-48bc-a839-5f558879b1c8@amd.com>
Date: Mon, 7 Dec 2026 23:41:24 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3] drm/amdgpu: reject UALink imports from peers outside
 the vPod
To: Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harish.Kasiviswanathan@amd.com, philip.yang@amd.com
References: <20261207165420.1108008-1-mukul.joshi@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261207165420.1108008-1-mukul.joshi@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0158.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ac::7) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA1PR12MB6556:EE_
X-MS-Office365-Filtering-Correlation-Id: 19aa3ba6-7d0b-4add-b5f3-08df54e58474
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|10067099003|56012099006|261102130727099003|261021121427099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: lHD4EnmrcaQwmAeqFlozRNZVzCx/+5b7FWHI4fIU0q7TLDi7aoSQvHXoHANr4It4WSBwqSPDyKujip1XojI2FOBeoOnFGspHluZ4mwnOcdKvOwH8l7npb4y8qYqM54Ep0u56FGBGb+beko2nMuer7ZaftKuqX/16Rdr1xJW/hdmsL1zi8vlPazU2mOKkwIpfsraCdBIi5lS2h3y9zh6uKnMTML6WEdpQFrMraXZDEMb+98D2v2IqACNeTN6XgFsbN6jYwixIRMrp+DVuOiISE2GIYvZa8zE63nQdsbDNDiFMrrIGMD49FdRdT9+2pjwrt5ZLl+kWdIK0vsQmFFZkm4l7V1ZPGh06nHwuTGjBAYIkXtImC8CGTpxR/VZObkZWwjbA5UWyT6ChdpyPLwhkWNSQb1ih71V6caKYbJT9ewS0Eu1Hujh4MwbKlbqSJnMzy/NLtmAurZ0Iuzdjhjo/K7tLCXnIU5J4QCLaFCf62sd9CSNMUUO3DEJTjIFpAkBjQiZeS+OjNB3eZwlBvL158fAHdg5nZ15iClJD7jZCV9AbdfQSGgr8VL9Z03sUNVdP8EqOyd2pYbr8gakWiLicdu6LtbYhApPgQMoXHXadq4MnLk23/iLxNRuRdFVuJ8hiSfks35gPLYkMGEh5jPK9Gtm99SbSwqo3PAbFrcMaUZg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(56012099006)(261102130727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SXlHRFJEcnJJMmRLTTNvZ2hKdndKUjJQbHNwcnBYY0Y5Y21HbVhpYkg3SC80?=
 =?utf-8?B?QXdJeXp3cjliUEJkWDc0OWpvWmdJY2pTMng5ZHdPV0RwM0dPQ2w5TE9GdFla?=
 =?utf-8?B?aDBuYUZ5QzE0ZXBLWW5GVU9UNzl3Zzk1SkNRTVkxUlRpR0VzYlBSb1kzam9U?=
 =?utf-8?B?NG5VekhkRnc1S05wbjdxQ0tCU3pCZnlEQ2lYTU1VclRiRGF4NjJQRnFuVXBw?=
 =?utf-8?B?c3pHVSttOU5ETnp0eEJZVjB4SDgzaGFDK3ZRdGRoQ1kweTN3L0dwdEZ4TGVQ?=
 =?utf-8?B?UnRkTisydityUlFEUHBGdEpGcDQyM2t2UWRMLzRCOHlMeGRXTllmMWRIS1NS?=
 =?utf-8?B?MVBDNC9aR21JU2VoRWtvRERiL0xhN0NqaW5KRk0xOWV0a0NNakh1d0ZIa0Vj?=
 =?utf-8?B?dzJUbDFyWlJacis5c2Mydm1DSFhJNVJIZThVcnNXNmxnNFEyMkoxRDFhUFpt?=
 =?utf-8?B?YUY0bVovTVpYTHFoY3VkL011cHNxcXhxQ29JQVVjdXFPaVNaNGkyVXA5dVBn?=
 =?utf-8?B?ZFk1T1M1S3gxQjhHK2kzTU9VNlBUUFc0czhvOTlLSDR6WUVjQ2F2Qm9SY1pr?=
 =?utf-8?B?Mytzb3hKOUFqTkZyOGZOUXdmMVVFRU5FYWVpdmhaT0VTM1pxN0NlNW1iajVB?=
 =?utf-8?B?dkMyclc1bGR6L0grendBdjJEMEJRVEJXRmFxcWxrWTByVGpESTZpR21UTnpS?=
 =?utf-8?B?dmN6aEZPMXkyMEdadGNlR2pQRXE4RGVKdEtNaGhtMUVyYUtYd1BueHdBS1Ft?=
 =?utf-8?B?MjBOeEYwSlQrSVM2M2VNYmNkWmNQdlpVYmtNb3QwM2dMdkRjaWh0RzdpTFgv?=
 =?utf-8?B?OS9PdTdnN1BlWlcxNUptbWo0dUJLV2xnb1RjSHpYOXdsMGJuUWNZOVNzeHFK?=
 =?utf-8?B?OTZ6OFpySmt3VkhrNlM5Zi9RbWVUWHdPZndPY2dYZFV1K3pHeXJSditmYVhR?=
 =?utf-8?B?TW9mc1lqQnF3OGt2aEpaZ3FGU2lnY0FoSHhhQTcxQjkvL3FlUUhWWVJ4TFpS?=
 =?utf-8?B?S2RISmx0bGQyL25EeFZ3QkNpbEhLYVFnQXN3OTRZaFZtejhPNTBtOUw1bXlE?=
 =?utf-8?B?bjR4NE5pQmQrRmdVSnFuS3l5ZFlUYVQ5MXRIcVBxZ0RPQ0swdVJHVmNOU3J2?=
 =?utf-8?B?cEF2MGRxcmFsclhsS1lvbVlieWJyMlJUZG1JY0g0SU1Jc1Z2RndMTkswaTNC?=
 =?utf-8?B?SnMrSzJWMGN5VmQxRDM3UWtDdFhTbHVCaFF4UGlnQ3M5d2NETEtMRVVnMUYr?=
 =?utf-8?B?Q0czb2w3eXZuSXpRTWY1OE5WMTRsZmN2eVdoNzJ5TkN2c0dsTUR3dlpLTFBU?=
 =?utf-8?B?aEh0OUNxN2FQaUFBNnZQaUtZQ0taYUl3YWpCK1pDSlJ0Tk5kWEt1a1ZlZy9p?=
 =?utf-8?B?cVlVSXpDaFpkQ1IzSHFBbis2YjFpbUxJdGhKTysrazNna0dGaHY2cWthSUVq?=
 =?utf-8?B?VWJnMTVwYzMxMnA1QUkwbGNXazljNWo5cDJFVVdVSlRFOVpZbDJYbmZyZTYy?=
 =?utf-8?B?L0thUWhxY05zSll3L0Q3VWJnNldZbU9ZclFmOE1maHg4WVJwM1ZaTFZHZjBl?=
 =?utf-8?B?b0p4d3QxZ1dPRjQ2RkRMdkdSSWJjSGFsQzVtL2xNWDBzK3pmTnJBUGs2anli?=
 =?utf-8?B?N2c1d0c4YVJNMW96eVJVS1pzcU9IMEJsT3hvS2FFN2JmazZid3B5cUlFcU9H?=
 =?utf-8?B?SUxVKy9SRlltTFZpNmloNmJEV3ZybFFubFo3UE1lUFc3enRtMWdhSFJRdmNw?=
 =?utf-8?B?UkQrd1ZabUs3cnVBMmZYdzhwUXYvaWgycTJ3Q1BXa2ZiR3FTZ0FiT2drMUo3?=
 =?utf-8?B?blRMUkJrenJlTDZZUzVqaTJpczhVZXZxRHhEcjh1SFViYTZlM0h4RzY1TmFm?=
 =?utf-8?B?Y2hGdEJwZlVydG5ia0JxYkFyMUJzYzU3Y2tVZjk2dTJLdXJ0akpzM2QyaWNC?=
 =?utf-8?B?Q2xkUUE1UkRrRk9SaXYwL0NHMUMxU3RPY0FPc3VGNnl3VGwvcTF6eEtzRWJR?=
 =?utf-8?B?d3ZQc3NEQ3doaWlaZVc5dVJkZnlvTUFIK0JwMDBRbVM5Wjg3QVgxcWx4dFdZ?=
 =?utf-8?B?OUMxVGpjSHozMUY1WXg4K3FrYkg0ajEzMS8yd3M1QlA4QXBNYmZQZ1J3cUpt?=
 =?utf-8?B?OG8xc29tSmNKMllWbUtpRU9zY01ockNnNTJyK2M0Z0V5RHpHV0hjeS9IZmZ5?=
 =?utf-8?B?SXFRb3Rnb0hZVFFLN1VxRjNjeFJ6Nmg0Tm0xT0ZTTHJRZFRFSlg3YjFYQXdj?=
 =?utf-8?B?YnRCd1E4OHdIZzhuMUVCOEdDR2JnbTdSekUzNGRZTVBvaFphMFN1QlpvKzRm?=
 =?utf-8?Q?ORET16kt8bJ8mukRLD?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19aa3ba6-7d0b-4add-b5f3-08df54e58474
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:41:25.8654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n0jd6vHlajGonJZmXs7BizId+MHEef0T42u0nPqPRc5mi2AAQDELXXOd4gvJe347OA6wg0Roui/kijxnlTPfbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6556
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

On 2026-12-07 11:53, Mukul Joshi wrote:
> remote->peer[] is only set up for active vPod members, but the import
> ioctl only range-checks the exporter's accelerator id. An unused id
> makes connection setup run on a zeroed peer: an uninitialized mutex
> and scheduler entity, and GPU address 0.
>
> Reject such ids in the import ioctl.
>
> Fixes: 8c583a03f24c ("drm/amdgpu: Implement UALink handle import ioctl")
> Fixes: aa574f2570d6 ("drm/amdgpu: Resync UALink ring wptr after reboot")
> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
> ---
> v1->v2:
> - Add the Fixes tag.
> v2-v3:
> - Drop redundant checks.
>
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 942292c40dce..f3fad3fd4714 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -58,6 +58,8 @@ static void amdgpu_ualink_reset_peer_rings(struct amdgpu_device *adev,
>   					   u32 remote_accel_id);
>   static int amdgpu_ualink_ring_resync_ptrs(struct amdgpu_device *adev,
>   					  u32 remote_accel_id);
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id);

As discussed offline, the patch is good as is. I'd only change the name 
of this function. Maybe "amdgpu_ualink_is_vpod_peer" would be clearer. 
With that fixed, the patch is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


>   
>   #define STRIP_NPA(addr)						\
>   	(((u64)(addr) & ~AMDGPU_UALINK_NPA_ADDR_GPUID_MASK))
> @@ -3899,6 +3901,13 @@ int amdgpu_ualink_import_handle(struct drm_device *dev,
>   		return amdgpu_ualink_local_import(adev, remote_acc_id,
>   						  &handle, fd_out);
>   
> +	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id)) {
> +		dev_dbg(adev->dev,
> +			"IMPORT: remote AccId:%u is not in the vPod\n",
> +			remote_acc_id);
> +		return -EINVAL;
> +	}
> +
>   	xa_lock(&adev->ualink.imp_xa);
>   	imp_xa_node = xa_load(&adev->ualink.imp_xa, handle.handle_lo);
>   
> @@ -4506,6 +4515,18 @@ static inline enum amdgpu_ualink_addr_mode ualink_addr_mode(struct amdgpu_device
>   	return adev->ualink.info->vpod.addr_mode;
>   }
>   
> +/*
> + * remote->peer[] (lock, scheduler entity, ring addresses and sizes) is only
> + * set up for members of the activation-time snapshot.
> + */
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id)
> +{
> +	struct amdgpu_ualink_remote *remote = to_remote(adev);
> +
> +	return remote && test_bit(accel_id, remote->active_accel_bits);
> +}
> +
>   /*
>    * address mode and NPA address for ring wptr, rptr, wb status, wb data
>    *
