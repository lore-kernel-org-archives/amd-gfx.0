Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF79606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B7KHHyiB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6DBD1125CC;
	Wed, 16 Dec 2026 09:02:09 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012030.outbound.protection.outlook.com [52.101.43.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D25EC1125CA
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:02:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MiK8Hvedg7o+6LNsjRZKHvsp/2LOoD9hUfthUZK3qU0zpQKx90zqIDo/f6M7GHaXYv8EMC4ujGwFo6DVqTe4jgjzzx8EpXkUiS8QAEh6qGW74shLlGlHC4KL76R1RRzxojJSS08OlIl90Gxa4V+05e3HFzSFkvhILgtDg/L0eIEama1v17d+DWbiGXxgkO7v1DSAnQLK92Vl9gk54G8mTzKvPK1ZIBe9kdBWgiMs/SW1lPLdASPvIDOl7r5gUQbIUs+bBTrCwVJQtHl6UJ3c94xZwtcsakva/zbN916d+ZrR5Xufo004tiHq6bjchb4YvoTPt+zqi5D0ihCJUrPBgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YdIaIj/WCKH7c285wh0T4T5p2Bcj5K5y6m3cXYV9k4w=;
 b=lRyp2SKn3hguqczbAf9T2FOTLlv2UAI9OCrO/hOAKZThetfX66EyRE+X6wvFlZQkxQEkbhBOu2p925icUA7P5hvpyhNW3S1dbij+/uAhWkP1ZD84NVVYp3uxqKZZ+wDOtLt8jU4eRK122+EEjNYxI3Bdp7nEhCPPLKq1pFjhdAvrJpY9I9Ik0WqVlBywSLUsU+v7UQZB4Da+ew2kUcWsnP/WVwD5o0ePCSk/cL5C8Q4fKxZ89+RnYq71EjgFkIR+zoWmpf8Fba1jA+BWeeDFuMX179Fy00zzArobbSg0HRRpbPF1n7QKuxs8N6dpluFsk2vJRXYs4qLnLVR+3NrYJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YdIaIj/WCKH7c285wh0T4T5p2Bcj5K5y6m3cXYV9k4w=;
 b=B7KHHyiB1a2HCsZMcFjBJsjG/OTJnzAxmjN2NNSKsXOzyd/D37uucHUHCTdbbDcJpwb409Fhn/POemTsPXRwanWkvcKSdK9ORMy9NhSTgjYc2bKdhCULkxcWPloTdB3hUroPcD4m9+XEUXxlww8eBM1db0QJNvK3OTcl4jtJWVs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8563.namprd12.prod.outlook.com (2603:10b6:8:165::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 09:01:51 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:01:50 +0000
Message-ID: <0e7160a9-e50c-4566-894a-627d90893d7b@amd.com>
Date: Wed, 16 Dec 2026 10:01:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: explain why amdgpu_vm_clear_freed() frees
 mappings on error
To: Amir Shetaia <amir.shetaia@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>
References: <20261215154914.1599833-1-amir.shetaia@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215154914.1599833-1-amir.shetaia@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0339.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8563:EE_
X-MS-Office365-Filtering-Correlation-Id: 4569d427-1e2e-4510-22c0-08df5b5338e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021121427099003|261009223027099003|261022105027099003|261022075727099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 77LNL2htVbcyH71o2B7dU92fx7fRSAQOqn2sfMu+GYlLrwUTx+v7XZwS/4C+F66ZNNsZfFHfyk6oIJ7BSqLVxTuWzLe9QZDp5E85opi6KBZKhORDIL/qE8ZdEKp0fB+zv+yW9VW9G4rf3X8Xtys+91tD/q77eJ1/Ccny/amotcPVxbyYWBQBcUp67i0LN17mgl7AwVYzYMGwEYGA6ZCPyFnnT7zj2UaEStCvfxQkW6Bkw2FvIxArqL46JMya9vkn7vNOwIoTjDE7cmHq+lJx1gDGANw6WR7PAQE//pR0q61JkJFQSKqfp4dnxsndGMLIB452aNOj4cCh12ap4QLvj0XIPzrq8bfoRvct/j2y/Kbmph9H8nCEr85hwV4Vo+NrafYKTrqYSsdbeIpYWkq5svLJv7kqcKAZmy/N02BUU8FUkuFDBY10nAMON0WKxNy5kRoepQH77y8ZXU5d1je16BiSOtBIRinbELTo5BgjSujy9lrJBMcfJgBTAHfhvTfgGIhkDj1DuVT25d7vBe9ZXdH3nlnJTTBYKKqROBWRkVF9FiQMp2dwfAbdJ5KJnX4UxymNXRxfzySMh72pUy/wcHWjnfreCXbqbT9phV+iSMYn+MRlDNnULlGeFeaRWvx1bM2GNPSK+8fTWPd4l3QXqEhXuozv6zF66RW1FZ2u9kY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFUxVjl1YmxUamhYMU9HWlh2NmdaQTlrdmR5LzdTNENBSDI1V2ZZUHBDbWtH?=
 =?utf-8?B?alZha2NVd3N1VUF2ZjArcEg2bzA5Q2N2YTdmTmh2cWU3NUNrUWw2cWN1ZWNP?=
 =?utf-8?B?SzA2dTZqTjl4Q1BldnJOV05BN0h1KzlNN2hTUS9FZWJyVmFwc3BsUVQzTTJv?=
 =?utf-8?B?SzF1NHJXbVhhTHZtck5JRzEyRkI2K3JFb1cyUDFOWnQ4eXVYZEJ2aXRUTENx?=
 =?utf-8?B?SjJnRXF2ZFZ2Q21aeGhzMWNPRE9pcjl0QnRCMkhVUHo0b29BUHZiRUYxcXBa?=
 =?utf-8?B?azJ0ejBrOExhSVd2Q0crb3IveStjKzlmTy9NK1ZBc0p6S1JQSDBFbVB0dU9I?=
 =?utf-8?B?WXdOdUJoZkdxeFFPVzN0S0p6MmRhWkZEZzk0UFFYaUdYTW9YSGNiOUpMWFBS?=
 =?utf-8?B?VlZ5MTYwdVpMdUhTNGJaaWx4YWhkL1J0SnpkS0JrNWdWNG1jY3BXYnlRbEg5?=
 =?utf-8?B?TEQ0aFAwNUhtbDREeVcxRVdBbGJsT0g5eEpDeGJHeTN4ZG85ckNPbUEyUVI0?=
 =?utf-8?B?SHQ0SldrT3RUcjdSTVhNdDBKUTZGNVlwSzVzS3VRVkN5aGMzTy80bjJJVDZ4?=
 =?utf-8?B?aFA2TTJ1dXZEKzlJR0t1VGxiUTRmT0pLY2FFU3B0NDN6RHdDeWdqT2tEbWJ6?=
 =?utf-8?B?QThIYy9OMTNrTnNkQm5wK2tNWmQ2QjkzZmVCdjJMZDUrMmpTbmFMWERBd0lZ?=
 =?utf-8?B?NDR5NkxlQXlQc3hsckZJY1VqSWppS0xIdWh5R1QzY3dlYW54UWZPRHN6NmQr?=
 =?utf-8?B?Y2tza0gvVmRPV1Z5R29raWFyTFJpQy9PZmpXRVFJK210ZHVNckxsYmc1TWx4?=
 =?utf-8?B?M1h0S2RTMUFjQVBqT2M5YUxJelAzdVRjOElnOXdIZ1JpWjlWZzB0bC95WUJN?=
 =?utf-8?B?UDE3Rzhyc0RRV2J5c01QdHBmL1RKUDZoWU5BeEZ2T09pMmtIa2JQWmRoSm9w?=
 =?utf-8?B?clE2UGVpSEEyNkx1eWtrNFZOdXAxaDlDOEx1enpzQ0RpMjFSdHI5QlZ3LytG?=
 =?utf-8?B?K0lhclZ0NUREckpzZUJ3NitNVm4xK1RwR3I2RklvV1ZhdFJ6SUFUa0ZIR0Rt?=
 =?utf-8?B?cGVDN0ptS0k3YXlYK1JkbW1WNUsrcEU5cWNjcWUrU0xTQjRMK2pWMFVxeE95?=
 =?utf-8?B?M2p3MWhPVzVOaDV4K1lJZGs0Y3dTVllpaHlRSFRGdTF1b0doKzAzM1N2YkZs?=
 =?utf-8?B?ZzVCaExXazJ4eWJoSytXM1JxcGN0anBXMVRUV1YvRDNDZHcwaEhhK1hlRnhw?=
 =?utf-8?B?UHJvVjA1QnY1OWIrLzdlTk0rb3BhSEtUVG84Vkhqcm9Za1dleUVsK2Z0SFhH?=
 =?utf-8?B?dmRvY3dGdi9iV2oyNTQvRHhGU1NnTExSME1aOXVCd3RRRnJQNmlTQnZLaFUw?=
 =?utf-8?B?QnRUMGRKNFZ2WFI2Y3FDVVJGWFJMcWE2L2FGdmlzRkQzYkVKbStKdzN5Mm5x?=
 =?utf-8?B?eGt0WEc3Q05kcTJLTnhPeDRLNlRuMUd3YWdqR2Z4NDk2ZGlWcUg3SFJSemtn?=
 =?utf-8?B?b01yUnhsSi8rTWdMMTFxU3BkTjEvbjRMYUNndE1YZ0NQZVUvWmV1RkF1Yk02?=
 =?utf-8?B?TVRMNXlOSmE3V2FacEsySTl4VjJDc0EwT3N6em9mUGFJczZEZHkrdjRRVHRM?=
 =?utf-8?B?Nm1WQi9idWM1L0t2WGt0Vm9NRzFPRCt4WG44bkhzWGhBTlFWeVhMZGpmd0U2?=
 =?utf-8?B?eDZUdlV0YjhUR2RWb1FCanJ1MHlDNEpZbkJuZ2ZqbEtWK09pSnVUYU9UblN3?=
 =?utf-8?B?bEpWbDdydFh1ckJETWtyMVlzK2tPcVpWMWtzT1NIYXRtRkEzVlBSSWxLUnJZ?=
 =?utf-8?B?K2J3a1lwM1V1U0RULzNvNm1DRkFqVzE0Ump5Ry8zZ0lRTzRKNmp0UTdpSmNq?=
 =?utf-8?B?Wk5YTVREdktQMVdDRVRvYjlTRjVnTkw4aTExc2xmazFDSldXZVNRdVF6Rk9l?=
 =?utf-8?B?OVhsMDZYUVpFZTZSbDFPNW5lU2tQQlJnWGpOeitxOXJWTDVjbXN1U3JuM0c5?=
 =?utf-8?B?VXo5WnpHL0M4QndpaHVCS2F0Z1lPMlRpdk1QV2NBY3ZtMlYvb0J1YWZFWW5y?=
 =?utf-8?B?SHYrQVhsWUFZMDdKNWlDQzlyTjJMR3lWZWhNa0VtNlNoZGRGWlE0bG1QQVlu?=
 =?utf-8?B?UTVJaVdUb2laQ2lMZnNuclRWbTlCYlloelZ3NDIra256cmFtREJNV09CMmNB?=
 =?utf-8?B?Y2FROUg4UXh1Rlhpc0J3Ym82QitIcGM2QlBYZjJaKzQ0WUxCR3ZWMXI2V3E5?=
 =?utf-8?B?SVNRRHhiR08xMW1jRmJSanYvKzZwai93Y3dBTXlTYVJQMnZhNCtBWmVJdFh1?=
 =?utf-8?Q?5r0+fQFpcKmVAsp50X?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4569d427-1e2e-4510-22c0-08df5b5338e7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:50.6569 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aJsxUnlWXk8MyPhQAl2dvI+Zk699ZM5tuJWXWn1fuzVBMceS94NR3brWSSAPnDDU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8563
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 16:49, Amir Shetaia wrote:
> Keeping the mapping on vm->freed when clearing its PTEs fails keeps
> getting proposed. Clearing a freed range only fails on device removal
> or IB allocation failure, and the VM is unusable after either, so say
> that in the code.
> 
> Suggested-by: Christian König <christian.koenig@amd.com>
> Signed-off-by: Amir Shetaia <amir.shetaia@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

One still remaining task is to make IB allocation failure less likely by using GFP_ATOMIC and if that then really fails to set vm->generation = ~0UL;

That should result in aborting everything and re-creating the page tables from scratch similar to VRAM loss during GPU reset.

Thanks for looking into that,
Christian.

> 
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 592a018598ba..a3da730cc06f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1659,6 +1659,9 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>  		r = amdgpu_vm_update_range(adev, vm, false, false, true, false,
>  					   &sync, mapping->start, mapping->last,
>  					   0, 0, 0, NULL, NULL, &f);
> +		/* Clearing only fails on device removal or IB allocation failure,
> +		 * both leave the VM unusable, so free the mapping either way.
> +		 */
>  		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>  		if (r) {
>  			dma_fence_put(f);

