Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44682606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BNv7f2k2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D74F110E825;
	Tue,  1 Dec 2026 05:44:16 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010026.outbound.protection.outlook.com
 [52.101.193.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4E5410E825;
 Tue,  1 Dec 2026 05:44:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=md9pKybq+jBCUzSNAYwAivSVz47F0+NpKIlCInv3a81PsZ1yg0vHIab5cD1H96YGZWQnLb0gPB5kqW9nfeqUtGwroEGnOMcjBTnxdc+jPzA1ZTafUHVgPZetCCln77Z1mKbnj3tz9Xy8LCHn/Z4Kxx870x9piO4ynuAQ4+vxeXCxXgFN7Kx8XC3CSVHs/qU39O+Zs71+trbJaVpHoQ56i41qlijjB5v9U1RIrEeuwNEFlmlWru++pRslssewdt1yBmp2/qz79pS3em3bd92JyUHrENViY9wEAInt//FZf8BsnspfuuplXw4GEEjC6JTvrkJuLRiMMtZ8tSPPTsaNrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nKje5FW99Ql3/xtx5acnsPo8nriBPY4CsbVNE1R7Cxs=;
 b=D87WBpiWfqeQrbYqcCZLfGEoG0sp6liVo5WRSkBnNuERrYSt0GM0zt0BHQCMKUn/I/qBBFCboJl9vv2DnPrDW+rECBvvsl97Rk1cm5YJzQr0a0x3ibg6+8V6JsZFbkYWU6aXBU6YMu9nRhMeJ6Fd1gJBK8HA5RluxdVJQ+E1DBUH5xB4EggiNsE7uPvk2Kr8NFBoZRbKdGNsSShHyKjwujWf2LXrzpaxNXpWT6VdqlPDLP5WDZUsF3GeKnMk4J1xLiQJP7u03oKY6IVXcJcK5dOF9/jyO+GJtJQ+aL3C12ZL0+PsGeiFq9XEzMyWOxMmB3X8pr1tqaBjGAXc2y+MMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nKje5FW99Ql3/xtx5acnsPo8nriBPY4CsbVNE1R7Cxs=;
 b=BNv7f2k2wmZoqsfkJu4AeZmI1Hf7xtacG2P6ghWZ7xpQB/AAkGcPHuIRS4xEYOAO8BRu1I3mAov662fj3yacsBsNgtEZZeYBpEPoeX04wl61dUg2zOm1eTxh9eumj2jg+uMvr4EsV5bS8U1yNg54RTQa0KwRcLEiJ4eHpmDGoFg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by MW5PR12MB5684.namprd12.prod.outlook.com (2603:10b6:303:1a1::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Tue, 1 Dec 2026
 05:44:07 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 05:44:07 +0000
Message-ID: <da24ee68-2fc5-42c4-9bef-a8ab4d2b5480@amd.com>
Date: Tue, 1 Dec 2026 11:14:01 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
To: Lin Huiyi <xinghui79@qq.com>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
 <tencent_446CA55358A7423ABD16D050C24164FA6B0A@qq.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <tencent_446CA55358A7423ABD16D050C24164FA6B0A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0073.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::6) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|MW5PR12MB5684:EE_
X-MS-Office365-Filtering-Correlation-Id: d5488de5-fcca-4284-1430-08df4f6e1d79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|261022075727099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261026135527099003|261022115727099003|261026130827099003|261021135927099003|261021133027099003|261021123027099003|261021121427099003|261021130227099003|261102123227099003|261022113327099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 6rMqf002h3AlrajBAX3qNMzKnWzm/ILKVk4ILlaa+0mHItCj94k7+t9KHY8YOviPYHgPSAQP58Y13aXT4UcYs+EhFifuhTx8UPKlgM+UrNkPW0oDkGBzz/vHMtRxel2Ayz1zc0IT6q7inlPACwHWvCYl8ulH6pNyUqxAChbssFG68nFZA6bweZPfZItIYO7BZOSSYsblOeSfohitx9Qfrq4YzL7pHg/S9l56m9JPp24Ocgs6UsqsalyNLkuiJ165F5K9dQObXkJmHHHiweHgP3uXQ5WmW/rpyuhZYznmDllyJTKDf1VRdLQ/WUPrJ7VOcfuc+vC2PncC53Y+0ObesWgtKHjjW7yTUv6NeI1v53VYS5u1Z31s3ALZTaH4Ve8arbbj+TKYvsRbLFicUK/9g1UybxPpctRuTwzz35eXJULSscHWlow5g1MBbm3g4WrfSrsSZfJS8AOCwtQh49dSmSLyoSXPMoJHVXh8h2rEuNl8KOKe7f/F8hhpsu6aJfFBgd5mzluo3qMHnSe6P0yLuXojfgJiJNu8rss/DyRTNY8MXxjq0CHAzkLKhnyrnm8Yk8VSXmyeNCCdn357ME3I2IotboOjjUSjUYH3E5BTGhDsvxEBUXlb9he82X9TRxp7AFFgCTCQlcFTqe3M8cbC1DsS1kYSDuQr1Q6aufadsho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(261022075727099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261026135527099003)(261022115727099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021130227099003)(261102123227099003)(261022113327099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2t3ZmdjYVJKQmhoUmk0WVpVMVo3bFQxVCtJRVdBZzAvdXg4NUUxakFyc1Za?=
 =?utf-8?B?N3ZvVGcxL2NxZEFmMjZmMnZkMlY1RkM2YnRFdUdUMDBseEczRml1eU8rcTZS?=
 =?utf-8?B?UlppSkQ0TlF2NUJLZExWYVBpZkh1MDZXOXZtTWVHWXJvdlFFR3g0QWR5WDV6?=
 =?utf-8?B?eWlGa3ZjamdUdURhdFVmSVBVZjk5V2JVSEM5RGJldTB3WjZLWUR4TUxSbGox?=
 =?utf-8?B?dmxSdGd6SkdpaThZNjJkV0dZOXZNSnlMVEwwTmNKdWRiNUsvOU43NGhkbGZK?=
 =?utf-8?B?ZDZsT3YrQThtcnoxemg0bkR6eDMvN3lRbnBYY0tNQjFLTXNheEpXcVpEVWt1?=
 =?utf-8?B?Q2c2R1hNMjZnZUdLNE5vbnN1OVJYME4xM3VBaGExTzlGdy9UYkVTNkNuMXZo?=
 =?utf-8?B?anpCUStyNGhiTXJ4Z2NvREFSdFlrVFIrQk9ERlNQWmllWDRNOThTYVRkRDVx?=
 =?utf-8?B?cE9xUUFmL3BRWVB1VVI0U29lOTRmcGZ2dTJpcWc2SVlZVlIxMmtleWx5M2Mw?=
 =?utf-8?B?blZvSGtYTGZtNzA0aWcrbjFBdStxc1M5OTQxN0Rtb2lDNndnUDhUa1BhN3ll?=
 =?utf-8?B?K3NPSGhlQWlGOGlEY1FWbGVGd1RZSElvaXFKbTEzS3JPVnlwWnRLczhja1Ra?=
 =?utf-8?B?RndFTC9HRUZqUjc3NEh6RGtnRkl2NWZacityb2xnR28yVGJKcFlERXlrbWRY?=
 =?utf-8?B?TW9uUnRJSWw5VlYxSHZpUDlNOUNiR1lJNGpOUkltdzhBeXlNcnZPV0lBOEh5?=
 =?utf-8?B?bURXNlJVbjM5Y29CMC9ndktIQk9nejRCZ1lCN3FEQXFSZGQ3dENGZ0I5eDBR?=
 =?utf-8?B?bEMrejBqVmR3TENyVFNuMllYVGlrNTdOYXN1WDZJck02QkNqb3lsdG8yUlha?=
 =?utf-8?B?cUNndWZ4cVhTb1RDZEhlS1JYR0xqRWUrbzNsd0pQK0FsSkRMcXJjcHgrTHBE?=
 =?utf-8?B?WU1ybVFKWDJHM2dzMnJ6SHJaM3hvMFg3UnRzSVpZQWIvZDNKNmNZUTVURGph?=
 =?utf-8?B?dmh4cHQ3OUVTblBGZE1mYjMvTVAyd1Y3eE5ZdWllK2x1UUtjQ1c3L0NBalVk?=
 =?utf-8?B?U0pnMGxienpLdFZ0bmVZSG1tbWxKS3JsRTJnWm0vSVB3N2FZWlVPOWsxS3di?=
 =?utf-8?B?MnZNWTdXRnZydTAvQTErc0xsY0luMStsQ1RGSkJxWDRRbWJOREwxYmI1M2Ey?=
 =?utf-8?B?U3NYdjdTSjFWWXZsRkUwNy9VVk5NTUh4NkVVQmpsSFNJREkwQWZWVE1oRzhv?=
 =?utf-8?B?VFZmbjdMVEpvZHBDN0YrakJ4dGh5TUFJYmYvNjhRNVdxSktPUTMxZjdBTnVW?=
 =?utf-8?B?VGpRUm9qN1lobldEc2JDODhRN09ZNC9aL2FOOXAwSVl5OWdlWG5acVM2cXpk?=
 =?utf-8?B?Wit2UkFjc1NielVmUk9FRmZtMnNHbEk5VmxQSlFmeStjOVNJTGZ0aml3SUNQ?=
 =?utf-8?B?a1NWZWMyZHlUYWtlcVFLaUZocW5iZ0xqeWRodm5COXVjZHVtRzlYRkhVSlJu?=
 =?utf-8?B?QzVqZTVSdkxpNWsraTFQYk52TG11YXNxa3YySFdRaVBjYWJ4dDB2Z2E4M3FC?=
 =?utf-8?B?cGxCVnlWaWRxbmszdjJuYkRXMmN6VnNDZVNPNHZpM1BFVWpqbUxvZXRxZWtt?=
 =?utf-8?B?WjkvclFQakhEK0R5V1RpdlhSN3Jac0d4ekdqamt3VUhJb3lJMnI4eTNGNlpS?=
 =?utf-8?B?TTREN0ZubDg4TnltLzRFbDN6TTlxVENvMU12OUZPVXdXZ0JORFVjNDZQclQv?=
 =?utf-8?B?dmE5b2Q5RDl4azZMWHFURGMxRHo2d0d6T2lTcjlCb3Q4TERSSUhSbUM1Rkt6?=
 =?utf-8?B?ZjgrK2ZXL0htQVYyUVpqbnB1Z3FINHdzUDloNHRBQXIzRERZbmlHcjRWZjJP?=
 =?utf-8?B?L2kwdFBpSlZxek9UZW5rSkhoL3NLZ2pOdUVZaDZKYTkwZEhDcmMvRldrN2k3?=
 =?utf-8?B?OHJVTGpESEdGUUlQUWRJQTkrTG05QVgyWlJGTi9Pb0s1YmJxcDFpSGQ0RnNl?=
 =?utf-8?B?dnhpKzVCY2tlUDJDK3A4d1BwUnBqbUdLQUZTNkJZQks4R1dXcFNudVhkNGJ5?=
 =?utf-8?B?dERIS29rSEQwSk45TlJ0WFBIbEUvNXNoL3BZSitCdURrdlVLZ1Z5TTZBT2p6?=
 =?utf-8?B?NVhWdGd6T2NxYTdOa0VxU0tEMXJRNVh0emNieThqSCtqWmozY2hUSXZVb0Rn?=
 =?utf-8?B?Zk9HTkhQMEFsRGpROWtDbWUvbVdPREk0R1dUL1VLMzZaU0lMUmV0VnhtVUVJ?=
 =?utf-8?B?ZTRqdm9Gb0xRVHNKK05iWU0rQW9WTUVDanhoOFo5ZXJjNGNsaWdieDBhVzZG?=
 =?utf-8?Q?rXW1wqrulGPoGV2F0i?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5488de5-fcca-4284-1430-08df4f6e1d79
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:44:07.2794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 90Z4j5Zv4zF3Ur1BC9+Tboxo4FerhwE9fCrtlLvz6O5hsC1hXXNLYd6t/omR4PlB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR12MB5684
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



On 01-Dec-26 10:32 AM, Lin Huiyi wrote:
> __check_local_vpod_integrity() collects the accelerator IDs of all local
> GPUs that belong to the vPod into a fixed-size local_accels[] array.  The
> loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
> and only filters peers by vPod membership, so every matching peer is
> appended unconditionally:
> 
> 		local_accels[n_local_accels++] = accel_id;
> 
> There is no check that n_local_accels stays below
> AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
> array can hold writes past the end of a stack array.  The oversized
> count is then propagated to peer_info->n_local_accels, and the
> downstream loops in amdgpu_ualink_is_local_accel() and
> activate_local_vpod() walk past the end of the peer's local_accels[]
> array as well.
> 
> Reject a pod that reports more local peers than the array can hold, and
> only copy the entries that were filled in.
> 
> Changes since v1:
> - Keep AMDGPU_UALINK_LOCAL_ACCELS_MAX at 8 as the current limit is
>    sufficient (Lijo Lazar).
> 
> Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index d025b4183b..b4fac5ecab 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -1243,6 +1243,12 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>   				 accel_id);
>   			return -EINVAL;
>   		}
> +		if (n_local_accels >= AMDGPU_UALINK_LOCAL_ACCELS_MAX) {
> +			dev_warn(adev->dev,
> +				 "UALINK: integrity fail: too many local vpod peers: %u (max %u)\n",
> +				 n_local_accels + 1, AMDGPU_UALINK_LOCAL_ACCELS_MAX);
> +			return -EINVAL;
> +		}

Missed this earlier. This check could be a generic one done outside the 
loop

unlikely (mgpu_info.num_gpu >= AMDGPU_UALINK_LOCAL_ACCELS_MAX)


Thanks,
Lijo

>   		local_accels[n_local_accels++] = accel_id;
>   	}
>   
> @@ -1257,7 +1263,7 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
>   
>   		peer_info->n_local_accels = n_local_accels;
>   		memcpy(peer_info->local_accels, local_accels,
> -		       sizeof(local_accels));
> +		       n_local_accels * sizeof(*local_accels));
>   	}
>   
>   	return 0;

