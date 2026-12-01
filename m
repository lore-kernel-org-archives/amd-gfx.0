Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16B7606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n5a/ELKR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41AD310E715;
	Tue,  1 Dec 2026 06:18:06 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011001.outbound.protection.outlook.com [52.101.57.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B41F10E586
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:17:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JGNvsseY1mlr7hWD0wDDJVL4YO+haE4ovuBE+/w1FpNDUHPNKeYrIfg8FtCMehSUSeimxxAxrP0vmnJJpvl3TE6QunzfVCV/vgb8wYPLD2Ib+8/B6pDIE3+IzUlT5s4xjSBnmF7GLDSkVTuytjhJ+mpm2IMYPIPMyTP3ZtoCbIeM6pPp1E0OMlpzskGO22YK2Aimp05oeUtv4fQoNbssUz8sj7sZ8Vb22yiE9303aJQiW7coGTLpYJBsx644SPaTv25LJgbY8RZu72Pg/17FmBMXjUsZbHbzGd5LWzmU37byovt9Eya3gQESZfX4UmiK1kmPFEGzjrdkHSJIDvxwpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2i6xAbbGCQK83FzsXX838iLYQNrLmqMFVLDO5pf3GA0=;
 b=OT6uH5yFzrPVty3BqWhdnd4iwq7UFdFd/idq5bug/j3GgGSo3G8/33lsuASDcxampTwIVaOQSETVFAx8R4kbvYOUZbmPdy/FB0YNz608aj7nf3MVX5udErPyZkbFdV6NZQiFV/q694EaPIhk+i6rL5WqUtlTUzRTbcb4xKpwscq7ps4QX0r7ml5+cQGvUwJTWHeWn1IGochifp67mOTxXftByf9uyPD42WaeILjucjczQLoKSS4oJekFjtl/QOuKP/ONudEPlu3IedNmWcbUWRR5+HSeeosDVBm6acThwTv9VmiFjkCWnRk5ptkMPP2WPcr+Y7Q70yWe1rmlVdQTVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2i6xAbbGCQK83FzsXX838iLYQNrLmqMFVLDO5pf3GA0=;
 b=n5a/ELKRx2M7fhjkQD3b6LLZY4PymPvboZ7vIvYCu9nZH4GsHpiE1QemL3Mc8BB1jXopTmwcpShuvKL18FAyOeigwHO2VLbd5baMFMkXRPdq5dCXSVBayDTwT402g2NZRJyFD4S9nlrfEvGbPT9t3HmjVSM/OIyQ2a/llBa2Gmo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by PH8PR12MB6818.namprd12.prod.outlook.com (2603:10b6:510:1c9::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 06:17:55 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:17:54 +0000
Message-ID: <5df172be-47fe-463a-bcc9-1b6e5a7071f9@amd.com>
Date: Tue, 1 Dec 2026 14:17:46 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 9/9] drm/amdgpu: use range unmap in amdgpu_vm_clear_freed
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-9-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-9-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0018.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::19) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|PH8PR12MB6818:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b722af3-4a29-44f9-6377-08df4f72d5d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|4143699003|261022105027099003|11063799006|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: +nyUy6HzHEOd+l6pwl7t6sX2QlwvodrkfzV0r2eUwpwuNlx6Q9dKQ4tKSxzv/ul9Zcu2Z1NJPT6qVBIi8ilckwYrlp/fTxVZ9rkmg1UwBJ/FBbUK3eop15xDlZHllQK+5gNUp8wykJYkkfv4DnlgsHiTkSvmJmv4NvPOuXjvcavHeFO/ca8pJxJJpHZJuRJzIsqiQ/TfHfTuYQGTKd7uD4q0fyYj9YKfioTGVF0cu5O5UA1IVVm2hkn63XFRwla7Yhl347vxxU3+xV+BOnDOzf+W+HEXKuY67XvwOqg4bkJUod9LKuIzdtY5X3j53VXKHO8kDgjcjFnOXHeZTFl/ci/R4U0PG/pxtjxpPpUlu1bSv7fJg9MU0Przkz6JG2BjcnnazQ14i2fhsCkv9Uw9Y6AORbdUwmSUuLZxrroQZjAgr3mKniIV+lyWacpIUGynQtjySilhMKlJfzcPz+voeP/1zWqV6e2Qg2mQZdbCnzolrb3yQbUeOrbiTrJ+dpfhaw9gj+rlB/6+6XLWoJDGvCz4Hcaln5czsgRjUhR63qjZgluyAjL8Zhh1XJHmWOvuujwuGKt9CkJS3ZOTDPBj5tjJC29GjoFHg1gk5++HdTE0KWkxKPV+rAbdjHL8xe639jNKHrubo/A8YriuGle7aYb1xmT28T4vsnFcKZXJFLU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(4143699003)(261022105027099003)(11063799006)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VnZBZXF4cXFLN0xHZkpoVyt6UzNOa1R1TEFoRXUwRzc1bmU3UXNrR1N5d1JH?=
 =?utf-8?B?N21DSEZtZExRR2dqTEdHaER3U2hUNmhVMlkxQVIrOWd1YnVHeWNPaWUyNW1X?=
 =?utf-8?B?SGRhTUlISHFrZU03QlI4SGNueGhQUUlDQS9HRjZsaTNFbEl2YTBPUkMzOGhv?=
 =?utf-8?B?cjh0REtyWEtaOXR2UEtrOTZycXpsVU1LY1h0N0pRc1lFR2hWelBQRDdjZkVG?=
 =?utf-8?B?NXlXSEZ5dVByMi9aUkxqd0l3ampEZlJ1R0JqRCt5MlpHUTZSdytZdklXTUdo?=
 =?utf-8?B?dUpkK3MwSEZIYXNWNXM3VEJMRHVsVWZwc2Y0c0Z3dThhSkZtMHNXZllua21P?=
 =?utf-8?B?YlFyTktTemtIbnU4TmdTQ3J2RFBhMXM3b1cycm5PeGdLZ1hMKzAwWFN5Qzl4?=
 =?utf-8?B?cytqK3FRblVTWUpLY0JTQ29FbGI5Y2duZzNsWFRjMklkWVE1Ri9QSVZBUWNF?=
 =?utf-8?B?K29zMzhlRk9NL1pFRlRJRnIxa2N5c0VmSGxkNVFVaTczRWQ5TG9jeEMvd2d2?=
 =?utf-8?B?RzNVbzNabk1kV2RoQzM0aW1nMjJzUjhMMUlSRFJGNjRzL2VYZk4xa2pMd29G?=
 =?utf-8?B?Yk1ML25PYU9Vd0lwWVlUWERQcWtZU2cxWCtPeHhpTGgzbjB3R0F4dnYxc01V?=
 =?utf-8?B?Y0w4Y2FsR080N0pMVkRucVJ1cWgyN1RUNlZHQjUvR3l2Sm9OUUhpaFVJNlNa?=
 =?utf-8?B?eXB3Zkl4M0JoYkVSY1U1YnNLdlRYdW0zRUFiSVQ0TmRmNExMUUNPOTByNEtM?=
 =?utf-8?B?Q2Z1dWZHbSs0bW9ldDM2Q28zQTZFcC8raHk3ZHkzR2g4SXdTZ0FDMTA3V1VC?=
 =?utf-8?B?VjlQdmhSZE81REk0bytLRW9sYWxBVkpmM1BkczRhS0hJSXJHSTJOeWkvUXZK?=
 =?utf-8?B?S2cvVVhOTGd1Vm1aam1yTEZnejYxNXNpdnNCK2hEMFlNZDd3WXkxVVNYaEp1?=
 =?utf-8?B?QnQ2U0VwcGVldzFMRE5YWjMzUTl2V0JTNUxhdm1raTdTWUNFZnk0WnNPUmF3?=
 =?utf-8?B?Z2FyVUdyM0xMMnAyZUxWRk9ZQWo2THdiZWpYclZ0K3NkMU96eWc3cXQrdWJh?=
 =?utf-8?B?cEF6MmZmQVJjdHdxbzE0ak5VMmphZnBmNGpscGdXTCtCeW54YUptTTVENVNq?=
 =?utf-8?B?a1FWak1FdCswTnRXcWE5RWNIa1pvbk1CUVprWmxDU2JIeUY5dGV3UWxvWmtD?=
 =?utf-8?B?U0JvZ3FUaEIrVUFqbTIzOGhlaVV0NDB4NThVRUhlaEhFMXNCRU5VNlJaQnM0?=
 =?utf-8?B?cGhtMkduUUV4Y2FOYjBBMnV3TXRDTHV5WThudFBzdFpXY3llTGtoMDJMOHRr?=
 =?utf-8?B?ME1EVENiUS9Vd2xsNzhQdEhlVGlqaFo1dkhBaGRwanlXOXVCZ1doZTNLeWtR?=
 =?utf-8?B?b0xwdFJWVXkrRzNVQnFLV012a0tjakhEL3RRVlhCTjdFdCtuQ3JwTVB0OHJR?=
 =?utf-8?B?MHBYZU54Q0JVcmFUQUhhRmVvcXdpamFPb3graXJMN3pjd2VJZy93YVdldGNo?=
 =?utf-8?B?VE5rYWUvS2YvWTRKWXRzNXVaZGQzKzFDUkdOWmgwWWc3S2E0TzRkMTlhWm5G?=
 =?utf-8?B?TXZTRnc5Q2M3MFJvSW84Z1BEMzhud3ovU3ZPMlF2UDhjZHJNZVlKb2MzbXFK?=
 =?utf-8?B?eW1UMDhrR0lPUUJVK0RaQVA1RGhOOWZ1U1RlSWZxb0E2ZkVYU0xJMXFEazBw?=
 =?utf-8?B?U3B3V3Q5NktqTGdLd0s2VGhjdFljMldDTkJwTlZzWWtmZ2JhNmJzZjcrWmtP?=
 =?utf-8?B?SlBuSS9ZNU5kYlFodUIzQ1JkWWI2QUFpYWlxS1g2dklOYktDUmtDTlIxZ2li?=
 =?utf-8?B?TElEem9CN2s5ZkpNS2w3UnhFWVR0QWRHenMxdlhrenlyaVNTRUhWM1BHMWdS?=
 =?utf-8?B?M2w5ZjJ5emE2T241Uk45Z0d3cFdoSnhEZmJvaDROc2lFSmtDRm9vdmJLTWVC?=
 =?utf-8?B?UTJiK1FIUUV4ZmMxUUxDY2x0dGFxREM0TWorMnlENmMvOCtYSWd5d1pEWTZ3?=
 =?utf-8?B?TmIwOHhna1dNTmNlS0RTL3N4VXo5c3Rmd3Zlc1lFYXJWdVl0NU5EeklLNnph?=
 =?utf-8?B?WmpaWnVyRi9rRXJMeG9HZ3d0NFV3Wm5LWDVtaVZXSUtJbEtvRjB0cDNBaDVy?=
 =?utf-8?B?QUE4aFM5WDdmSkNGMGc2alZyNnRMWUlRQmFKc09xcHBmRmdieGRvdGRpc3pN?=
 =?utf-8?B?MTJKaWl2RDEweFFVMXdFWlF2bW41UWtOMHFpSzVIQlRGTFVJbjBMSTJzMzBG?=
 =?utf-8?B?UktCcWxyWVhvOWg2YndWVjY4dDQvZXYwZHp3SGI2QmdRUWkwRHkrcTk0Tnpq?=
 =?utf-8?B?aVRrYWFXZGE3ZWU0dHd5bTRhSDBIMm1jR3FRNysrSjdHYjZzak5SUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b722af3-4a29-44f9-6377-08df4f72d5d8
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:17:54.6721 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8iuOfj7IBmj/0bbCYXa6HOpmRLvj68FNOmfxC71x0GiYFPkjsKQc0ncbKXjPs99Bt/dn1Hqs/5g6P/8aRBykhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6818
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
> Instead of abusing the mapping function. Has the clear advantage that
> unmap_range can't fail with page tables allocation should anything go
> wrong.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 5 ++---
>   1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 55bfe4eebc190..bdbd40e29528b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1675,9 +1675,8 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>   			struct amdgpu_bo_va_mapping, list);
>   		list_del(&mapping->list);
>   
> -		r = amdgpu_vm_map_range(adev, vm, true, false,
> -					&sync, mapping->start, mapping->last,
> -					0, 0, 0, NULL, NULL, NULL, &f);
> +		r = amdgpu_vm_unmap_range(adev, vm, false, &sync,
> +					  mapping->start, mapping->last, &f);
>   		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>   		if (r) {
>   			dma_fence_put(f);

Tested-by: Honglei Huang <honghuan@amd.com>

