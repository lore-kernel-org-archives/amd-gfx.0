Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E65606A331
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 04:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eIWL6KAO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C93210E060;
	Tue,  1 Dec 2026 04:22:23 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013009.outbound.protection.outlook.com
 [40.93.196.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E62D10E060;
 Tue,  1 Dec 2026 04:22:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E4108aJ4sWX69ulS2w0/KQg/g6CrrUhM7KM3ol27vXFlxvdTXchP1Rp9PHwEAU2o4XkSYPWoePqFm5TCPpkjPwxa5vyMVorpW/YdNVlKD6vMuaQapnkx+oMxfSeFGXxTiLREK5uGbleUuRB1x5QQ5mbmSlxd1RlVp2uD21uXTf+Y+UD970uPqy+CG7y/XDRMMtIOxR+wsuwazXyrqKhP+HAMLct76KjG6dCejGB3I6hvGwOaIbok3QRLz3CTnmZNLmIeJ/i2y+O1y9/+sZ3e/vBJZpluaY610Z7+xztAOoNx+cSlevT/pib4A7mGIQJ/BfFGTKkPbJx8Czz4WxLjwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gp0j2GieQ0WnUvnH9SQDC79dVnZxShsFGkYbWW5puw4=;
 b=irr0QpakcZnCWhHD0B2IbYoXzsGQ8WisCmlp2KU85UIhZhGdRQK3CWfE8jJEawxpX8UDAx+skNrTow8C6zCuaKq7aekUJ8svmXKUe9MOcBmkgL8dg6FSEthgL4oBEh9ecYXmkUtFLiz920OwtHmXn8kRIBQ9lLPv5KitJTwNNYCQZlNCwdZOzp86Dnw0iqC7m1LZzTVwLMXjBPLgR+m0llKFRATDXFDJkm0zEj6bVIqr6cbeh59yIwGRTBbgFRlFORFGhBcpBaTM+XQv8KYAGkrs+l32L1s91fPI11WczH4KVmNEU3lyAm1Y0GhERcteSQ75BBGFGMFP9FFkVhecfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gp0j2GieQ0WnUvnH9SQDC79dVnZxShsFGkYbWW5puw4=;
 b=eIWL6KAO6t4U5TYyThl89RezXGs5vVY6noRTnhtqAFrQ8sZLtvSEtikVIpoxpCmJmaOaOaWPdIXe7bVGJaGTaP+yvbIh+VAFPIhvt/vvV2LsUlUvVeGoglebIUfGh6fQHrJebnkimlhbKjoSG1WOl4mGOl94aCFkugTvw/ILSUw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CH8PR12MB9766.namprd12.prod.outlook.com (2603:10b6:610:2b6::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 04:22:13 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:22:13 +0000
Message-ID: <0ff1ff17-c878-4102-b271-38e35a6aafe1@amd.com>
Date: Tue, 1 Dec 2026 09:52:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
To: Lin Huiyi <xinghui79@qq.com>, alexander.deucher@amd.com,
 christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
References: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0306.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:220::18) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CH8PR12MB9766:EE_
X-MS-Office365-Filtering-Correlation-Id: db556837-7387-42b5-e587-08df4f62acdf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021121427099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261021130227099003|261021133027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: NC2BwUFnHlc55pRO97LRadPFLI2oU7Wt1PAfyxYHZbGDTyfhHS0TYqRRkVShradIKFnGHNN7LQOnv/CxnmN+/+C08cl25CwuEBE2xqhVPv0jA+f7yuueedp9S57ibHoy2ARQzeXdJ7bPem5lME9BCj8aEZsoOOWS3VUdhtL27dBkxM9zHLuQ+F1oBY9KFGs3Ue+JFucSKMvO5ezUkLDX5jpHFDOdSIqNhqP1RMy4PcOtHEvSyJ4HxwXSBXS6sJxd4qkg2Gye21XjXANBeVb9WspqaV7ARVbaXWyHyqUHGMdqQ2tbQjCgLenjJXMYt+kLkdwUCGHPCcyk5PXnHQ9cO0LsNw8AQN4qIN15m7HfPxgTHlibIRRkdgfftK9jFbeCATJWiGaS2qCMk4JddCobqCSVcypGZl5INGQvIi70Z2qCEK5+ITcGYxQrtGnY0THT8CGtgqMdjY8IyM+h0HC8VLgla3lScneTQ+ddpMX+rTS1JAuOu7Jdc4XslMoi9Jea0lStXAq1mOtq5oCGjbrpnBIuNYtM2IZJnOYYL1SCHrYqVZzMH2f25SROn9GKq95IjCnBIvuYjy2loilIA8lRrHT/5YSv8qeEzzd1dYAFkb5oKKd1v3i7snlMOmOppJvrb0b4nEazDg2bqdSP92NSbvwFN80W+a51+oA1aFOL3n8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021130227099003)(261021133027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R3dPbk53QUk3Wlk4UTFBMmxMTXFsZVJER2tYczhJKzZ0SlhUNzFmVEwyeWlK?=
 =?utf-8?B?elowWVpEQnNzaHV2bW1uK2JPSmkwT204L0E0dHBzTjIxRUFjMFBvajNqZ1BL?=
 =?utf-8?B?aUVvWUhTTXUvMXNLSmNUZmtqRUtTQW5XT3ZmVVh1UFQyZ0hqWGpNaUFWSml5?=
 =?utf-8?B?Tm9adTEvV3R4elA2VG1FYVlPakZvQjNUVnNZZnlqK3p2TVMwUXAxQ1Z2azBM?=
 =?utf-8?B?MHc5b1FFVEFSRWVTdUFYeEVmNytocUdIVlFIR1A4Qkc5dlBoUkdhQ0I1bHA5?=
 =?utf-8?B?VHBkQzUzclpDTFBGMWo2SDBtekdxaklKb1hwUVFtSmpVOEpwVDR3dTJxaTF3?=
 =?utf-8?B?dUgvYmZxTmhMY1oyTHcxakdjQVJ6NFd1T0ZKL3NRa3dralpiRWtqYWp2RVQw?=
 =?utf-8?B?R0RXY2hrOUpNSitQaHpLYkUvK0IycGpBeVBTelpaaGxQYy9pYXlwN1FudE1z?=
 =?utf-8?B?UFNPbjJXR0hnTnhjSUc5ZHFIK05SSHd4aVBnSHlrUHdmTDlvUE1xUTFNOW9n?=
 =?utf-8?B?ZnBrbktWRS9mdEQyMlN6cmVjalVZMy9XOUJyR3NRNm5iVmsva0pNbGdncitQ?=
 =?utf-8?B?cDR2MVhHTzBKQnV5bmZZZndWbmUvbzMraTJoRkk2Vk5WakJ6Vk9uTTFEYVJV?=
 =?utf-8?B?STh4U1R3WHlaYkxnTUJmSy9yQkVTeTN2KzFocHpCLzlzQ3AxSXhDREcwcU1a?=
 =?utf-8?B?SnpvUU9kMEFLZldISG9hQ1AvOWt1MFY0UUtNdXprQ3JGWndBVEpzLzJqQ01H?=
 =?utf-8?B?c1JNZUQydExycG9TZWtPM1lrcURZcE9iRk9JWFN6TWZYR2t0bHkzOTY2Y2N4?=
 =?utf-8?B?TVBaVW9RUEpIZitYK2ZTcFBLcTQrZkdJbis0S2trQkJHRkxZNDZNMDFlNUtV?=
 =?utf-8?B?YWlTU2l0RThrWVRPSzRCc3k5c1VvUkNTaURDamVidHYyNEkyemdzdTlQZzJC?=
 =?utf-8?B?aEFBV2x5Z0NaTVRIV1FKWkVzaVJ6TjY1SjNBTUtBc0pHMHRNQ0dxS1ZQV2Zk?=
 =?utf-8?B?VzNTQ1lnc0lFbkI3TnNrWGxtQWJtOE1KMGhuOXVrTHZEZmhJNG83ZkJjQ1Bq?=
 =?utf-8?B?RTdJVHE5THlTMWJodnUwY0VuYm5BcE1CekdTcmE5N1hURzV3c3Njb0Q0TmI5?=
 =?utf-8?B?d0JmZjRnbE00cVhKcFZVZHhDRWRTUkZXemcwS0lUTm5EaEsvYTBEdWVJcE1u?=
 =?utf-8?B?cCtEaDJQdDcxSUpDVWFZNGg0dnJidVdKamJCOEcxc2VMdXhUQmpYcWs0QSt2?=
 =?utf-8?B?OVpMNHdtR1pGVUE0SEJ4a2JEZzUwZlpqZk1oMDRONUlxVlFHN2d3Y0swSVFn?=
 =?utf-8?B?cGY0UGZUNk5pSmdtSzVuOFNzTlcyY0podDBSa2dlazBRbldGKy8zdC83blc4?=
 =?utf-8?B?RCtENjQ1RVQ5RVZYbDBRMnBsbm5oV1c5OFdTV29adi90QVM0SEJGMktTVGlM?=
 =?utf-8?B?N29PWTlVMGhQbDhXVDhnZEl4RklRay9QaUd3aWtjRU5pcFI4SHJMOE5MRGxT?=
 =?utf-8?B?Y2dFRFNUOGZJUlp6dmhLYzhDMGJaODhZeTlaWWVQNFhUT2syc2FtMEFZc2JN?=
 =?utf-8?B?UWR0UUNlQmlqb1p4OWtvdFRXT0VtbXNvNjlzMTRVeCtZdGdNWEFzcTd1cG8v?=
 =?utf-8?B?NjFldmI3UnVwUTRNWWh3VDVuWTJrdHVaUk1Lek9sbmRiMm9kUG5EVWY4RGhF?=
 =?utf-8?B?YVVPcTM5TjdrTHl5Nlp3RFUwbkFWTytvdGpBZWlvNUhVYmY4S0o5MitPRFJj?=
 =?utf-8?B?bzA4VlA5TFQ2ek9HU1lobXphMUFpVHl6QnhuQ3U3UW5hc0pDalI1b0lnaDRV?=
 =?utf-8?B?dEhsaHJURTMyYWFxK2xobFRUdmxYQmdmc2YvWkRDSmhOcFFUeXFtY0xmVEhr?=
 =?utf-8?B?dmRRNDBpZFI1blVuUnFta0J1MXBtVWRJUmR0Y2dacllmbjM4WWovMU1Rd2w2?=
 =?utf-8?B?ZjVId0czcUxvaWFhUDZ4UjE2UmFjbXJIbDFJYjF6VEZlMlZ4V1RxWHlVWSt4?=
 =?utf-8?B?dGVKSUtLUjF5czJvN1hJWjR0WFFqLys1YjZBQVlWK09HSTFQbmMxRFE4RnVT?=
 =?utf-8?B?WWNudlZYSUxrYUZEQU9zNWFYU2NuNUhmMGhGTHBxZmMyNjlGbUhWaytjWEZa?=
 =?utf-8?B?YWdDZFNJV3BValNnalJ4WlBsQ1cxRFhWbGoyWHJPNWRUSCtBL3V1QllSWkl6?=
 =?utf-8?B?T2JzRDNwV0pTczdVZWNGbGg5REFFdHlsTkZOczVqTXNRd3J2amRhZTRoeVVR?=
 =?utf-8?B?cjRwYkRsOVRzNzl5WllxS1NjbXB4Vk40R0UxYU4zWWRndXdsREUrZWFjM0Q4?=
 =?utf-8?Q?71o8760ILvlDR4e57J?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db556837-7387-42b5-e587-08df4f62acdf
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:22:13.7158 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8TwsiI+L1I5+H628eRA9HANuwSIXI3YuxTdnyFjRp+cf1QeU/1DNmmj/g3E/nOxp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9766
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30-Nov-26 7:44 PM, Lin Huiyi wrote:
> [Some people who received this message don't often get email from xinghui79@qq.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> __check_local_vpod_integrity() collects the accelerator IDs of all local
> GPUs that belong to the vPod into a fixed-size local_accels[] array. The
> loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
> and only filters peers by vPod membership, so every matching peer is
> appended unconditionally:
> 
>          local_accels[n_local_accels++] = accel_id;
> 
> There is no check that n_local_accels stays below
> AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
> array can hold writes past the end of a stack array. The oversized
> count is then propagated to peer_info->n_local_accels, and the
> downstream loops in amdgpu_ualink_is_local_accel() and
> activate_local_vpod() walk past the end of the peer's local_accels[]
> array as well.
> 
> The firmware interface allows up to PSP_GFX_MAX_LOCAL_GPUS_UAL_V1 (16)
> local GPUs per node, so fix the capacity to that value and reject a pod
> that reports more local peers than the array can hold.
> 
> Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h | 2 +-
>   2 files changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index d025b4183b..b4fac5ecab 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -1243,6 +1243,12 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>                                   accel_id);
>                          return -EINVAL;
>                  }
> +               if (n_local_accels >= AMDGPU_UALINK_LOCAL_ACCELS_MAX) {
> +                       dev_warn(adev->dev,
> +                                "UALINK: integrity fail: too many local vpod peers: %u (max %u)\n",
> +                                n_local_accels + 1, AMDGPU_UALINK_LOCAL_ACCELS_MAX);
> +                       return -EINVAL;
> +               }
>                  local_accels[n_local_accels++] = accel_id;
>          }
> 
> @@ -1257,7 +1263,7 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
> 
>                  peer_info->n_local_accels = n_local_accels;
>                  memcpy(peer_info->local_accels, local_accels,
> -                      sizeof(local_accels));
> +                      n_local_accels * sizeof(*local_accels));

This is incorrect.

>          }
> 
>          return 0;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
> index 85c9a9634a..c8577a94a4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
> @@ -34,7 +34,7 @@ struct amdgpu_device;
>   struct amdgpu_xcp;
> 
>   #define AMDGPU_UALINK_ACCEL_MAX 256
> -#define AMDGPU_UALINK_LOCAL_ACCELS_MAX 8
> +#define AMDGPU_UALINK_LOCAL_ACCELS_MAX 16

Current max of 8 is sufficient.

Thanks,
Lijo

>   #define AMDGPU_UALINK_STATIONS_MAX 64
> 
>   /* A vpod_id of 0 is reserved and treated as invalid/no vPod */
> --
> 2.56.1

