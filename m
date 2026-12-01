Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368E1606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UI5DRWEd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3C0B10ED56;
	Tue,  1 Dec 2026 06:16:39 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010062.outbound.protection.outlook.com [52.101.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35D7D10ED56
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:16:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wNPeyr3vdCxpHRmA5sxWHMqUHf8ILsj7VCuuJk11fqRYRP2gQG1nBa/skdNVGt8bjgCQoP+fbExT81e3dlkFE9Aid2y2vMJ5k7+kOBkWyD/zCcBZ5h5VApnw0jLtIiVvQPBD2JczZb0melY9IGDxzWZigvn7aECv3RcOFklBzFIIVQ+RQel2rSNs6UDfPCnSKYj6zg+C/qxrbobWK3lktBG9a08DjWZ3xH90sJJDJPKRLne74aUAoM/H9ggkP+n2pUgv2T9w2M2jNAX6INKiryR/cO9FFEH5eji+C/YxiGdcKlfuhAB87rFaTyQFJ1yfC1tMm2kYfMVq39Wx5eTtww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QpwS0BPjm5/PO4/OAOhix4dxHvijyNvr84K12ff2MF0=;
 b=U3EVLzleLKm+lnWBoE9oR5WCTX6DxFQToOAtaMYdbLf4zaDgD4kSGTQP1AyhB8WSZ0J5JEq9PE+QOAU4Cx0hhYcC+W3KFpT6R6teIEPGkB8ftdYoKiHeriUnDpOXfQN+Ifb9WA2mX0L0KsZLLK6DfreALbGZfcZAg44uYJ9MdVtEuWFzQADGQRqf9EV2QXTbURp/CdoU2QmkfUKqCafMhwiJRdxM1XNS4gr2BEOXqyGnReDBz9O1hDPc+tkn4THv5pibJeOHIBtEBa8NrXRJ1OATgauTUjVt+EWJfZuYPnO0KIjnqadYC1eTgYzQKZmDoZJ0wPwx5YveqfGmPtygeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QpwS0BPjm5/PO4/OAOhix4dxHvijyNvr84K12ff2MF0=;
 b=UI5DRWEdMdVm7XbSOCAS60kzIX/57bcJ9PBqveZ0EJsMiVBB2fItj2qiyJgfWVvLIIj5Y8+bt+bNwUvqySlU98wowLr3tLovwOoLYd3o/UKC/brYw5/urh3+lpe0Oi+GfYXY9ZlDfnmVfDMkFRJks50YLCw7Cq0HrJmClSRff20=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:16:30 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:16:30 +0000
Message-ID: <e931f7f2-25d9-41d1-97f2-f7c1effb0fdd@amd.com>
Date: Tue, 1 Dec 2026 14:16:22 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] drm/amdgpu: drop immediate updates from
 amdgpu_vm_update_range
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-5-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-5-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR03CA0014.apcprd03.prod.outlook.com
 (2603:1096:4:297::15) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: fbf24041-41af-4062-4e4b-08df4f72a3c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261022105027099003|261022075727099003|261102123227099003|56012099006|11063799006|10067099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261021121427099003|18002099003|261009223027099003|22082099003|6133799003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 714krsdWWWorI92/dRYpqEk2HicR3mm3SoPxgoTS369L7TsrO4IQllLrqgOTfSbhTuzqXvhiH38oZ0a19pvpXXUVpT1KEPO3PUiUegSrA5p8lQDa6F8sdslRq/4ZPbh61zcSexJm1gNFsdhskYLd13fNZHy0xx6kDsb71sk0dgwo9kpb548J1IbIJBIRlHy4jg8HvvyUuzIEktMxl8HjdERJgCW53oBeoswZXfJJlpto5KBEGDcDYv49lKZpqIamHLp1kk+1HC8W7aAsxjVDx0yV4MGnN4/TI8y+wRwNvpK1ASHE/gHUB6Uj1cwMRIxbHLoxmlqoQ5J8p0myRINhQ0YOxHIsaWggb+kK8Dcknc+Uc7vgmayBsoBX/LhZYVEAPy+hYUyP3cmvsLBqfMFBUNENF6cFoTjRftE4pY+lON1/EiBSEisalLfrbkccwW3daQq7AmpqqV7T9rvErclbpk7neQuptNFkvM+U6i3oMG1bw1alVS3AwVlEeA4un/W6/ozhe2O4wWY0ZWxR1+TlTeqX+aIeqjB20wEWUaNdRZlYqPUG6yDX+jsVzC+BeBxLm20pOoXK3MDYr0AapitiuJYKOjXzFUhWJxJUSbp+alG+Hl8vxIGdjNkXPD7/mv+u1+viWMIZWAK5f9FxksVCro1yp2doboMOKhBDNuxNa64=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261022105027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(261009223027099003)(22082099003)(6133799003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnVjTUJ2Q1ViOGFtQnNNc2R0RVZPd2dBc2tLZElWV0NMZkZDUEhlTmluQXN4?=
 =?utf-8?B?UzZSSUlSOVJncDdHb1FOOHZDdFpZS2NGZkZla3FMUlNKT2xPZjBqM1lOTlo5?=
 =?utf-8?B?bUFSb0QwZGxHbTZ6Q2Yybm5XWklZUGNIUXR4TDFmVGNVeW1QN21SZVZ4UC9z?=
 =?utf-8?B?TXorbS8ySWRLMFQ5VWx6a213QmlNSFNjWDQwdVJ6Uy9FWm5HN285M1ZiQ3hR?=
 =?utf-8?B?VExqNGlOcUVoSVlKZTNzT0VpT1dpS1o4RTRDMlVnOWxkMTZEUHh6alhYQzI0?=
 =?utf-8?B?T21mWmw0Q1d4VTdELzRxVHh2YkhJUFFRaTBGZ1RIaWNKNFFYNVdHUVpLbE5R?=
 =?utf-8?B?cTFBS2tUeGozMWg3b053V2hpWWFZdmtEUmp2aFU0eUhnNlJDWEdaTU41R1c4?=
 =?utf-8?B?VlAwRkdDOWdJdElqWWcwVldhODdUeUVDOG1FMnBnY0hWMnFualA5UGEvcXdS?=
 =?utf-8?B?SHdUT1hIWExzNUlINXFTY2s1VlBpYTNtSzcralUxNlpEd3N3UURpdFpPMXZW?=
 =?utf-8?B?WUl2TjNkR2RmQVBmS0pTQ2VkeSs1L2ZTMXdsNi9XRUo4UVE1NU91Q1I3R0x3?=
 =?utf-8?B?SlFMRWJTWGJFSWh0Y01YamgzWmZ1MENyYVFNQU02OHRkakx2amp0N2ZqVzVR?=
 =?utf-8?B?YzdwdGRqVGsvN2doemNyNUYxdVVPQkc4NGw0ZHUvTWtEVjBGbTJOT09JZ0xH?=
 =?utf-8?B?Q2xqelRtR3NXNjRSMzlFTGt2bnpYMERzZzZyVU1BK3JCa3FrUGU5NkpuU29p?=
 =?utf-8?B?SmpsSEYyS3FFaUZzNGZmQnRsbndBajJHaysxQTI0RzRLbTZ3K2swS1l2SmI0?=
 =?utf-8?B?TlJqbDlvL0ZHSVpHUmdrcmJlTmgwV1lRSXFqOXdFalgwbTdtOWFOTXJRVWVl?=
 =?utf-8?B?UnFPNDlwenVXSFlRcGlHcVdUR2FySWdDSUhEaCt5Y1JqOVNCKzVlNGxFV2l1?=
 =?utf-8?B?bHgra0ROWWVlS0swYlVuTTJ3U25xaW1rV2VRdE1WYUVKemFFcW5kajJwSkNv?=
 =?utf-8?B?NU5kZlR6M001dUM3ZlFsckUzVWd5U1NIclkzU1ZzM1E4ck9tUXNhT3ZEaW1l?=
 =?utf-8?B?TEFnMnJaMUtwR1B1ZWI3cDRhWC9Eb3dNZjdmWFJFaEFySVVtZkhYZDBYdkdI?=
 =?utf-8?B?SitIZG1YZmdLeGZjSHVJbEoxNjFsYWY3UHB4ZG9vN2NOTncrNXQyb0VSWnB2?=
 =?utf-8?B?dE02RlZIOFhGSDB0U0NKaDU5enAvTXJJVEZjVWRxM3QrU0UrSG5VT2pvZWk3?=
 =?utf-8?B?U1B5V09YbnVjYTcrWTB1UGxUYUR1ZlJyVFlHQlBzd1R0VisxM0JTUkx5OGdH?=
 =?utf-8?B?a1NxOGx5Qngzc29qN0kxUEllM2ZyWFNKR1RwWXkrV1lxNStRU2pyV3FMNjIz?=
 =?utf-8?B?TUVvM1BYOGNXYWIwek5VRzczeHpzbmI2M3VneG1TWWcrazd1TTdiSmRIeVdL?=
 =?utf-8?B?RXVuK3BhaEZsUUh2OGxKZ2tTWjI2dlpEYzkwaXo4enZSaWRIbjVsZEMzd3Rt?=
 =?utf-8?B?eExySnN6T054NE8zTlVUd0ozSHpvNmdGQVBZTXN5QXpLaGJ4ZTJXOVBmTU16?=
 =?utf-8?B?MjZldEtGY1VvNmYwaHlUWks3d3k2Vk16Z1dYQy9ZU2Y0ZThIYnJQb1pPT05F?=
 =?utf-8?B?RjFGNjU4WlVWMGJVZE5yOGlWZk42RFFVL1VVZXJnWGlYTDV6a1k1dHFUZENz?=
 =?utf-8?B?ZlVQeEd3ZjExQk9NTlZRU2FTOWNPVFI1TU1WUDVTY05kQytZS0lyR2tUeHUv?=
 =?utf-8?B?VEtoVFU2UEF6MVZiOTZVaGpqMEw3NmU0TlFVMDhLQ3lzTWIrUDR2UHNxdU5k?=
 =?utf-8?B?MVJrM2QrN0pOTDhCc0ZVdWF6VkExQndPRklwNGt4WHdjVlY3dHVGZ0p3WkRG?=
 =?utf-8?B?OVhFTnoyQjZUdHorZXNvN1E0ejA2SEJPa1JpdnV2ck00SVVkTEg3c0pzOWtM?=
 =?utf-8?B?b3M4SFc4OXVBbjFyTFJUNmhuYWR4emZveUlBa2pycll2eVc1QXZ6aDVvOFVt?=
 =?utf-8?B?Slowc0MySUoweVY3ZUpCYyt6RWsrUEM2d0xUY25qaUU0K0toVEIxVW0ybGt6?=
 =?utf-8?B?ck02Q1F5dUNIQmNQS3ZVNWpORjRoL3lIRTNyQ2YzejN6RVo2RWFjK0YwbEQw?=
 =?utf-8?B?amJiR1c2TFpmajdtcGd0bUt0bzRpby9hQ1hKYzV5TjhtbHFMK1RuQWFIOWMz?=
 =?utf-8?B?bkd5TGh0QXRNMXVmYlIrczdFdU9VK0ZHV3BXZFUzTXlFQXpSS2F3V2VwSVp2?=
 =?utf-8?B?bTl3YjBvdHh1U1liRDZGTjJaZjZKMUhZWWhZSnczL1V2Y293RTYxR2E3YVhD?=
 =?utf-8?B?V3dkOWs5YmRYemlFUGhvVFJnOUpOMnJTU1g1dGo4TkF6MDR1blVpUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbf24041-41af-4062-4e4b-08df4f72a3c6
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:16:30.6723 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YPByMuBp27hA9Uhxbq5updy1PYevFGp2lbj8WG1eRf6eO65pQBGS9a4h0UlnkiGCbTIf7VigtRZ2QIoaLmmLow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8471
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



On 9/28/2026 11:10 PM, Christian König wrote:
> That case is handled by amdgpu_vm_update_leaves now.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c    | 42 +++++++++----------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 21 ++++------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        | 11 +++--
>   .../gpu/drm/amd/amdgpu/amdgpu_vm_internal.h   |  5 +--
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c     | 13 ++----
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c          |  4 +-
>   6 files changed, 43 insertions(+), 53 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 6e937f31a5b1a..aac97dca36e33 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -2056,9 +2056,9 @@ static int amdgpu_ualink_unmap_npa_addr(struct amdgpu_device *adev,
>   		return r;
>   	}
>   
> -	r = amdgpu_vm_update_range(adev, vm, false, false, true,
> -				false, NULL, npa_addr, npa_addr + size - 1,
> -				pte_value, 0, 0, NULL, NULL, &vm->last_update);
> +	r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL, npa_addr,
> +				   npa_addr + size - 1, pte_value, 0, 0, NULL,
> +				   NULL, &vm->last_update);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"Failed to unmap NPA addr (%llx) from NPA VM\n", npa_addr);
> @@ -2108,10 +2108,10 @@ static int amdgpu_ualink_map_npa_addr(struct amdgpu_device *adev, u64 npa_addr,
>   		return r;
>   	}
>   
> -	r = amdgpu_vm_update_range(adev, vm, false, false, true,
> -				false, NULL, npa_addr, npa_addr + size - 1,
> -				pte_flags, offset, adev->vm_manager.vram_base_offset,
> -				bo->tbo.resource, NULL, &vm->last_update);
> +	r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL, npa_addr,
> +				   npa_addr + size - 1, pte_flags, offset,
> +				   adev->vm_manager.vram_base_offset,
> +				   bo->tbo.resource, NULL, &vm->last_update);
>   	if (r) {
>   		dev_warn(adev->dev,
>   			"Failed to map NPA addr (%llx) into NPA VM\n", npa_addr);
> @@ -2645,10 +2645,12 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>   			"RETRY-RPC: setting PTE.X=1 for NPA:%llx remote:%u pte:0x%llx\n",
>   			npa_addr, remote_acc_id, pte_flags);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, false, true,
> -					false, NULL, npa_addr, npa_addr + size - 1,
> -					pte_flags, 0, adev->vm_manager.vram_base_offset,
> -					bo->tbo.resource, NULL, &vm->last_update);
> +		r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL,
> +					   npa_addr, npa_addr + size - 1,
> +					   pte_flags, 0,
> +					   adev->vm_manager.vram_base_offset,
> +					   bo->tbo.resource, NULL,
> +					   &vm->last_update);
>   
>   		if (r)
>   			dev_warn(adev->dev,
> @@ -2781,10 +2783,10 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>   			npa_addr, exp_xa_node->handle.handle_hi, exp_xa_node->handle.handle_lo,
>   			remote_acc_id, pte_value);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false,
> -					   false, true, false, NULL, npa_addr,
> -					   npa_addr + size - 1, pte_value, 0,
> -					   0, NULL, NULL, &vm->last_update);
> +		r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL,
> +					   npa_addr, npa_addr + size - 1,
> +					   pte_value, 0, 0, NULL, NULL,
> +					   &vm->last_update);
>   
>   		if (r)
>   			dev_err(adev->dev,
> @@ -4567,9 +4569,8 @@ static int amdgpu_ualink_npa_vm_map_range(struct amdgpu_device *adev, struct amd
>   		offset, size_in_pages << AMDGPU_GPU_PAGE_SHIFT, pte_flags,
>   		npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
>   
> -	r = amdgpu_vm_update_range(adev, npa_vm, false, false, true,
> -				   false, NULL, npa_in_pages,
> -				   npa_in_pages + size_in_pages - 1,
> +	r = amdgpu_vm_update_range(adev, npa_vm, false, true, false, NULL,
> +				   npa_in_pages, npa_in_pages + size_in_pages - 1,
>   				   pte_flags, offset, adev->vm_manager.vram_base_offset,
>   				   bo->tbo.resource, NULL, &npa_vm->last_update);
>   	if (r)
> @@ -4602,9 +4603,8 @@ static int amdgpu_ualink_npa_vm_unmap_range(struct amdgpu_device *adev, struct a
>   		offset, size_in_pages << AMDGPU_GPU_PAGE_SHIFT, pte_flags,
>   		npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
>   
> -	r = amdgpu_vm_update_range(adev, npa_vm, false, false, true,
> -				   false, NULL, npa_in_pages,
> -				   npa_in_pages + size_in_pages - 1,
> +	r = amdgpu_vm_update_range(adev, npa_vm, false, true, false, NULL,
> +				   npa_in_pages, npa_in_pages + size_in_pages - 1,
>   				   pte_flags, offset, 0, bo->tbo.resource, NULL,
>   				   &npa_vm->last_update);
>   	if (r)
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index d6358cbfcc9b1..017ec0ac0870d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1108,7 +1108,6 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
>    *
>    * @adev: amdgpu_device pointer to use for commands
>    * @vm: the VM to update the range
> - * @immediate: immediate submission in a page fault
>    * @unlocked: unlocked invalidation during MM callback
>    * @flush_tlb: trigger tlb invalidation after update completed
>    * @allow_override: change MTYPE for local NUMA nodes
> @@ -1128,12 +1127,11 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
>    * 0 for success, negative erro code for failure.
>    */
>   int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -			   bool immediate, bool unlocked, bool flush_tlb,
> -			   bool allow_override, struct amdgpu_sync *sync,
> -			   uint64_t start, uint64_t last, uint64_t flags,
> -			   uint64_t offset, uint64_t vram_base,
> -			   struct ttm_resource *res, dma_addr_t *pages_addr,
> -			   struct dma_fence **fence)
> +			   bool unlocked, bool flush_tlb, bool allow_override,
> +			   struct amdgpu_sync *sync, uint64_t start,
> +			   uint64_t last, uint64_t flags, uint64_t offset,
> +			   uint64_t vram_base, struct ttm_resource *res,
> +			   dma_addr_t *pages_addr, struct dma_fence **fence)
>   {
>   	struct amdgpu_vm_tlb_seq_struct *tlb_cb;
>   	struct amdgpu_vm_update_params params;
> @@ -1163,7 +1161,6 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	memset(&params, 0, sizeof(params));
>   	params.adev = adev;
>   	params.vm = vm;
> -	params.immediate = immediate;
>   	params.pages_addr = pages_addr;
>   	params.unlocked = unlocked;
>   	params.needs_flush = flush_tlb;
> @@ -1389,7 +1386,7 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev, struct amdgpu_bo_va *bo_va,
>   
>   		trace_amdgpu_vm_bo_update(mapping);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, false, flush_tlb,
> +		r = amdgpu_vm_update_range(adev, vm, false, flush_tlb,
>   					   !uncached, &sync, mapping->start,
>   					   mapping->last, update_flags,
>   					   mapping->offset, vram_base, mem,
> @@ -1600,7 +1597,7 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>   			struct amdgpu_bo_va_mapping, list);
>   		list_del(&mapping->list);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, false, true, false,
> +		r = amdgpu_vm_update_range(adev, vm, false, true, false,
>   					   &sync, mapping->start, mapping->last,
>   					   0, 0, 0, NULL, NULL, &f);
>   		amdgpu_vm_free_mapping(adev, vm, mapping, f);
> @@ -2661,7 +2658,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	vm->tlb_fence_context = dma_fence_context_alloc(1);
>   
>   	r = amdgpu_vm_pt_create(adev, vm, adev->vm_manager.root_level,
> -				false, &root, xcp_id);
> +				&root, xcp_id);
>   	if (r)
>   		goto error_free_delayed;
>   
> @@ -2677,7 +2674,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	if (r)
>   		goto error_free_root;
>   
> -	r = amdgpu_vm_pt_clear(adev, vm, root, false);
> +	r = amdgpu_vm_pt_clear(adev, vm, root);
>   	if (r)
>   		goto error_free_root;
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index ec5cd38fe4e34..3ff17625a8c0c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -466,12 +466,11 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
>   void amdgpu_vm_bo_base_init(struct amdgpu_vm_bo_base *base,
>   			    struct amdgpu_vm *vm, struct amdgpu_bo *bo);
>   int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -			   bool immediate, bool unlocked, bool flush_tlb,
> -			   bool allow_override, struct amdgpu_sync *sync,
> -			   uint64_t start, uint64_t last, uint64_t flags,
> -			   uint64_t offset, uint64_t vram_base,
> -			   struct ttm_resource *res, dma_addr_t *pages_addr,
> -			   struct dma_fence **fence);
> +			   bool unlocked, bool flush_tlb, bool allow_override,
> +			   struct amdgpu_sync *sync, uint64_t start,
> +			   uint64_t last, uint64_t flags, uint64_t offset,
> +			   uint64_t vram_base, struct ttm_resource *res,
> +			   dma_addr_t *pages_addr, struct dma_fence **fence);
>   int amdgpu_vm_bo_update(struct amdgpu_device *adev,
>   			struct amdgpu_bo_va *bo_va,
>   			bool clear);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index dafdb3a001b8e..89fdeff0575ef 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -116,10 +116,9 @@ struct amdgpu_vm_update_funcs {
>   };
>   
>   int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -		       struct amdgpu_bo_vm *vmbo, bool immediate);
> +		       struct amdgpu_bo_vm *vmbo);
>   int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -			int level, bool immediate, struct amdgpu_bo_vm **vmbo,
> -			int32_t xcp_id);
> +			int level, struct amdgpu_bo_vm **vmbo, int32_t xcp_id);
>   void amdgpu_vm_pt_free_root(struct amdgpu_device *adev, struct amdgpu_vm *vm);
>   int amdgpu_vm_pde_update(struct amdgpu_vm_update_params *params,
>   			 struct amdgpu_vm_bo_base *entry);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 27003b03b5fdb..50c41e39e2a2b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -379,7 +379,6 @@ static uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
>    * @adev: amdgpu_device pointer
>    * @vm: VM to clear BO from
>    * @vmbo: BO to clear
> - * @immediate: use an immediate update
>    *
>    * Root PD needs to be reserved when calling this.
>    *
> @@ -387,7 +386,7 @@ static uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
>    * 0 on success, errno otherwise.
>    */
>   int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -		       struct amdgpu_bo_vm *vmbo, bool immediate)
> +		       struct amdgpu_bo_vm *vmbo)
>   {
>   	unsigned int level = adev->vm_manager.root_level;
>   	struct ttm_operation_ctx ctx = { true, false };
> @@ -423,7 +422,6 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	memset(&params, 0, sizeof(params));
>   	params.adev = adev;
>   	params.vm = vm;
> -	params.immediate = immediate;
>   
>   	r = vm->update_funcs->prepare(&params, NULL,
>   				      AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR);
> @@ -447,13 +445,11 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>    * @adev: amdgpu_device pointer
>    * @vm: requesting vm
>    * @level: the page table level
> - * @immediate: use a immediate update
>    * @vmbo: pointer to the buffer object pointer
>    * @xcp_id: GPU partition id
>    */
>   int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -			int level, bool immediate, struct amdgpu_bo_vm **vmbo,
> -			int32_t xcp_id)
> +			int level, struct amdgpu_bo_vm **vmbo, int32_t xcp_id)
>   {
>   	struct amdgpu_bo_param bp;
>   	unsigned int num_entries;
> @@ -484,7 +480,6 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   		bp.flags |= AMDGPU_GEM_CREATE_CPU_ACCESS_REQUIRED;
>   
>   	bp.type = ttm_bo_type_kernel;
> -	bp.no_wait_gpu = immediate;
>   	bp.xcp_id_plus1 = xcp_id + 1;
>   
>   	if (vm->root.bo)
> @@ -534,7 +529,7 @@ static int amdgpu_vm_pt_alloc(struct amdgpu_vm_update_params *p,
>   		return 0;
>   
>   	amdgpu_vm_end_critical(p);
> -	r = amdgpu_vm_pt_create(p->adev, p->vm, cursor->level, p->immediate,
> +	r = amdgpu_vm_pt_create(p->adev, p->vm, cursor->level,
>   				&pt, p->vm->root.bo->xcp_id);
>   	r2 = amdgpu_vm_begin_critical(p);
>   	if (r)
> @@ -548,7 +543,7 @@ static int amdgpu_vm_pt_alloc(struct amdgpu_vm_update_params *p,
>   	pt_bo = &pt->bo;
>   	pt_bo->parent = amdgpu_bo_ref(cursor->parent->bo);
>   	amdgpu_vm_bo_base_init(entry, p->vm, pt_bo);
> -	r = amdgpu_vm_pt_clear(p->adev, p->vm, pt, p->immediate);
> +	r = amdgpu_vm_pt_clear(p->adev, p->vm, pt);
>   	if (r)
>   		goto error_unpin;
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index a99dbedf3cd4f..411bd3394442a 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -1411,7 +1411,7 @@ svm_range_unmap_from_gpu(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   		return -EINVAL;
>   	}
>   
> -	return amdgpu_vm_update_range(adev, vm, false, true, true, false, NULL, gpu_start,
> +	return amdgpu_vm_update_range(adev, vm, true, true, false, NULL, gpu_start,
>   				      gpu_end, init_pte_value, 0, 0, NULL, NULL,
>   				      fence);
>   }
> @@ -1523,7 +1523,7 @@ svm_range_map_to_gpu(struct kfd_process_device *pdd, struct svm_range *prange,
>   			 (last_domain == SVM_RANGE_VRAM_DOMAIN) ? 1 : 0,
>   			 pte_flags);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, false, flush_tlb, true,
> +		r = amdgpu_vm_update_range(adev, vm, false, flush_tlb, true,
>   					   NULL, gpu_start, gpu_end,
>   					   pte_flags,
>   					   (last_start - prange->start) << PAGE_SHIFT,

Tested-by: Honglei Huang <honghuan@amd.com>


