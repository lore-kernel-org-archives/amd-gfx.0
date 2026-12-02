Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE38B606A320
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 00:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vrMSWtZl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4230C10FC5C;
	Wed,  2 Dec 2026 00:33:07 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010002.outbound.protection.outlook.com
 [40.93.198.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAB6610EAFA
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 00:33:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nSQ5T+13nxrJJotgLJvvx1aKYIwa2I89fXXWxRJYv9kCu6rRAObbIPXjaQ7APdVeRWBN90YTmXvDcHwoFuIwOnnnr1vlCj3MUGcjg1nqn3+s2q5iC+ATg1QToVJTPFqB1t5bTNVcjF32gt4dSHXtfw8bxLWGmVhHUMtf3azbcPzIEkaHbQDny3dUsbQDFL814HpNo1karguPPQ6TOMivERDIawfhN7KRRgyiKe1pvDuLZ/rZHFFyXHJMVjIl0Oy+DK7OPvnzlU85nd5rJqSsBGKKkpEZ6J4kG/zrqD3y/cDjEEkTSNAKW0914TgM6xTAD/pmmAP3Pu6MsTwp8yhItA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5OaF0MbiuerKDqYMiW9QwHQsaYMn67vgTepi6zJhuUM=;
 b=o8BUzR8tSJljyxVX++hhq2iLqIrvYPk6GBA6CFf6n1jlIay0x5OBXzErhGuZ4pavnjb3F9cBBBw8ks4Zoks6ueHjeRtoWLR7h9iDU2RGcr6MW2VKS5Qkt2JFqqdQ2wyQdLEs5l4aljrkmjcePC5uVpPZutISI2J91Yjbq21rbjF2V2qBgKEx/4Hyw8iZBXQIM4ZKN2/0fzfOVVGxSE7jM+mf5zJ/oA0dTXVyIMtodRTcvNA32mRfX5lnfrtHL7mkMpst+YEgVlCPumFJFh8WDFzZd0Nph0fG5aioXtqa0+yGhBWPMLGxdb+q89lnbKyyb+Y5YIOOcnOLKCMQsiBdHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5OaF0MbiuerKDqYMiW9QwHQsaYMn67vgTepi6zJhuUM=;
 b=vrMSWtZlADU3fxCzAdj28qa/rLV1v32dQwiOWpfUvYBIB/df9+Buq1ASfyxrOqRs+SnWm+Qvu7+GJ9wCvBsWRAVvJH5VkMRA8baajlREgqQqazPcKTVxxuWBO8xkWjbGxLNeoAYh9oMCOiO89dulzBikrH7+QgZ2veG03C47mfY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5336.namprd12.prod.outlook.com (2603:10b6:208:314::8)
 by SA0PR12MB4446.namprd12.prod.outlook.com (2603:10b6:806:71::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 00:32:57 +0000
Received: from BL1PR12MB5336.namprd12.prod.outlook.com
 ([fe80::576a:69b5:929c:8640]) by BL1PR12MB5336.namprd12.prod.outlook.com
 ([fe80::576a:69b5:929c:8640%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 00:32:56 +0000
Message-ID: <31326bb7-2125-49d0-9946-1a98f9cb1aab@amd.com>
Date: Tue, 1 Dec 2026 19:32:53 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation
 across engines
To: "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
References: <20261102154823.20736-1-jinhuieric.huang@amd.com>
 <c1fa1903-0822-4a2e-85a0-12c0244569ed@amd.com>
 <eb4995f0-4c57-455b-b081-46446cf8bfc1@amd.com>
 <7f55a7a9-12c3-446f-b33f-c281aa40e5dd@amd.com>
 <CH8PR12MB918461FAC2424AA37CA23EA1858C4D2@CH8PR12MB918461.namprd12.prod.outlook.com>
Content-Language: en-US
From: Eric Huang <jinhuieric.huang@amd.com>
In-Reply-To: <CH8PR12MB918461FAC2424AA37CA23EA1858C4D2@CH8PR12MB918461.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR07CA0040.namprd07.prod.outlook.com
 (2603:10b6:610:5b::14) To BL1PR12MB5336.namprd12.prod.outlook.com
 (2603:10b6:208:314::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5336:EE_|SA0PR12MB4446:EE_
X-MS-Office365-Filtering-Correlation-Id: 39686b70-c4e6-4afa-9a98-08df500bcf70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261021123027099003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4Rp4ks48ZlZR+mwJbGtz9slMIYBcCnwTZtHepp8kSCqEIdmFYTcZNxIpFMfTg/3Zj2fk4RFREIdfEiVgEVJPoiE61JjBV4hZeascPsR9zkRts95RvZ6qi3j7pkv/8tV0wUZ0Wb8g9Mzo8laam93fdAPEAOXNaQueVJEfBJ+/63JrhTbj0Zp05DhW5GZNDhsFokJO47/zu0sE4YBICOX13d6z2nIjxRWZzYjbTiFH8mQuRAdx+8KivcsBSyTPcG8vZ1QLS5/BplZ5zPFgAwrc2MbjXTAx60B80D/CHWA1JtIpZLOnW2d/VtVlHlNm/SZmb8SOL/XZly3Qt90FQNDYDawNS4pvy7lV55MlpAWeaVX5fzB60dL0bt2PXQi6RSFeXpDVVkWVSPDl9xN6ssQaeAAfdOuvuvfYtwF0zUjulmYJi8WLyaD4F1dhp4pTp1Xd+Lk/panpaJt7MWslwSgsBoD/um99CWVSAOAw66TkLrWmRxjNgLhu6ZtMFC/xvoLniR4DEHZpW7OIkFdbkLhexesUakg19DG0khquUngQk29jc6m6QKa2pbu/z5AnWolK13T2pd8/FRzCCcju/m3h0/fRjo9Gaci2WicyG8HU54VQ6M5G3VW+OtAsHlW1aXihgqCVVq5mOk/N9cI60yOiZAwGdcZbKpePbEBpSrN1fWg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5336.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWN1SGNXUUxmZVdFRktkMVZ4RzlsSE5YZ2NZWnA5TDd1VHNQQlgwRy9LZ1ZY?=
 =?utf-8?B?UDh3eHZuWm0rclhYWjZoYWZ4M0lseXI3aUhqSFB2NUwrWVV0MHZCTXlOZWhs?=
 =?utf-8?B?djY2MFE3U3pxTjM5WHhvZjZDYkxBK1pESGVRbGErUlBoT24xS1dkdTR1SmdP?=
 =?utf-8?B?aWRqMElvSlJXWUJsaWxNQXlaKy85UDNtWm5kbXhnUkEvTWVoRzNzdkU5SHM5?=
 =?utf-8?B?eUY0Sm5HVERIYTQ0RGRubmZNbkgxR3h0UVZlajZZQUxKMlFWa0NkcUtwVGVv?=
 =?utf-8?B?L3AzVWh2cGRDaThlSUR0Z1o4Rm96YzNDU3lIQzR1TEg0dlVJcG9JYkVHRXZJ?=
 =?utf-8?B?dm5haTUzS3BLbEp1cDQ4bFZuT3FLZ2xvUW1TWkxiZU5ITWNFdVJPOTNNQmc5?=
 =?utf-8?B?aVN4dU84a09KL0tDc0hBUHhaUUhYZkJDdmltRklLakhFVXozTm1xc1l3bEdU?=
 =?utf-8?B?ZE5hbDZKZ1pIeHVOaDc2c0ZjemdjUVA4OWp4ZFhLcHJyb05RTWRMSy8rVVlZ?=
 =?utf-8?B?akFEalUwcVlVc1gyTmFtMFpoN21XREtsSnA4aVJWRzZ2bG1idUsvWUt4VmM5?=
 =?utf-8?B?QVM5UE5aRXU5dzV0MGtMOEQrbU9ham1SbFcyYm9HcExTV1NCNmc3enpmWFFT?=
 =?utf-8?B?bi9FeUlMS3JWUStGbFVYZ2lwUE14NEkxZlJhY0hDNXl2a1FXWDRlK2JncDdu?=
 =?utf-8?B?a2lNdjRtRHBEZDZVL0lleDVjaTJMNWRUVWowOU5PeEZoRk53RDFla1FBTmlG?=
 =?utf-8?B?dlNuUEg0TzBPc0Z0VnNwem50MkFpa0RnRUIvNDZmaExVeDZMV3lxSUI3eDk4?=
 =?utf-8?B?NVg2RnhlK2xsR3lQaHlVbWtxd09kSWFSMWpCc3N6emwyLy9sMXVJdUQrYmpC?=
 =?utf-8?B?bEptWFo0YkhZQ0pIZmRHRk9qS0VjbEp6WjA3YmExQVFyRzk3U01OZFFpVDVI?=
 =?utf-8?B?VE5Wc0xKNDNxbk1Sb2g5U3FkRnpMZDRkcnFSbUY4b0RxZmhLT05rbDBEMlJV?=
 =?utf-8?B?bHFrMktjZHRpS0ltZFNHdmxPQmVCZ25BY2hmeFZETVpzVEhpRWxNOTNPZXFo?=
 =?utf-8?B?ZmVuWEVTdFNvNzhlbWlyZlZKWllhZW9LOExlcjFiUU9KK3VJejlQQTJTQ2JO?=
 =?utf-8?B?SFR1TVhTWnA2WmVQSXFSbThORXhhQWpsTXlmT0lvdDR6NmJoUEZHM2hSYlR6?=
 =?utf-8?B?bm9PTDdKUU1EdlZXVzBIdFdoWm8xOWFHL1Y5YjQrenhhV1I2NkRBdXJPTHNR?=
 =?utf-8?B?RnIwMjNCMjFqblFlUzBVNSt0Tnp4SWszUU5iVlhvTzlOL2tsMVBzZm1XaHVW?=
 =?utf-8?B?dTBsY2g4L1hrOHVJTlpvMVUwZ2pLRlVvTkhDSU54UGlXck5BaEFvK3ZqeDY2?=
 =?utf-8?B?MzBYcHdMYTdaTVdBNkNmTkxIM2MwUjA4RDliSktwSDU2SlExVGNmU1RtOXhp?=
 =?utf-8?B?Wi81dGxlT0RsRkpWTm1RdEJhVXB6clBwQjNTeGFlUWt1ZitUV09BV3pBcTda?=
 =?utf-8?B?QUFQcmtvUVFIakE5REZDSTRxeGUyOU5XNHp1eUtQUG1JWUF3dnlMUmFJbFJH?=
 =?utf-8?B?ajBnY2pRNEV3QkJaYVN6bUZxTnRDNmxxV29WUDlWZDdrK2NDSjQxZ1F3cXk5?=
 =?utf-8?B?NGtOZ2hkUWI1WkVoOHJkTWNtZVZoa3ZXS2x0cDc5OTNIWWU0ejdIMEVjSXhL?=
 =?utf-8?B?UWZMbFlCRzFOeU9ZTS8xU21mVWEraE1JSDhRdGRTMld0Y2pQTWVvemM2NjVy?=
 =?utf-8?B?K2NYZ2k4REdHQmtxL00rZUFidEl3WCtyUGRpTC9OZ09vVzhuK1BuS1FkT1Zw?=
 =?utf-8?B?MlZMUVNLLytrY1hmWis4M1hlbkVGRUk3OGlBMTdrbU5zbUVOeHBSNmxCVXBa?=
 =?utf-8?B?MDA0dTYrWkkwdVVwV201ZXdzdGMvVk5XTCtGOHY0bENiMWZycDN5Y0prYWZ2?=
 =?utf-8?B?c2ZDTmxLbnc0eWxncVdraXUvSkpsRzNSNkVNaGozaCswenBvUXNSNG01QXg5?=
 =?utf-8?B?QmJMQXUySUpvQWZKTmVkemFWSGNFRWV1bEY0UlRkOHhoNHVYSGNWTmI1emJP?=
 =?utf-8?B?b2JDeTZxOGxSc3BzVTQ2akpmYjJTTzlFR25SUzZkMW13TUhzMGVjQnR2N3kr?=
 =?utf-8?B?VDJHTjBlTWxpUDR5bjd4YjQ4WmV4b2xrdUVvTkZxUkczMVFPOGxZTlUyMENB?=
 =?utf-8?B?YnlySnBBRVNPZG5lMStaZlFHa3hZekI1R3licTBXRFJtczBPWEswZlZYZTBs?=
 =?utf-8?B?eHpNM0JJRWRXd0tzVXcyTUVMUjMyeGkzb3pIWlpaQ3FtaHpXRWlSNXBvVGI3?=
 =?utf-8?Q?2HGBcf4tL0+49dTl2Q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39686b70-c4e6-4afa-9a98-08df500bcf70
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5336.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:32:56.6985 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: za+jvSdNr/SFlSR8IhCvHYiEW7keMDabkrItIb9eqjTZqfKd3g6MaJ73ttOlOe2SWEvPqerFxhqp2LncWyliqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4446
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


On 2026-12-01 18:36, Kasiviswanathan, Harish wrote:
> Hi Eric,
>
> This looks mostly good. Only minor issues :
>   - Some ASICs have kfd->device_info.num_reserved_sdma_queues_per_engine = 2; set. On these ASICs the behaviour is different. Do you want to fix this for consistency?
The new function pick_sdma_engine is using bitmap from 
dqm->xgmi_sdma_bitmap/dqm->sdma_bitmap, which are initialized in 
function init_sdma_bitmaps, and 
kfd->device_info.num_reserved_sdma_queues_per_engine have been masked 
out in both bitmaps, so the case has been considered in initialization 
time. If it is not what you mean "the behaviour is different", can you 
elaborate it?
>   - If this is not useful for devices that use MES, should we just disable it?
Currently in KFD we do submit q->sdma_engine_id/queue_id into MES via 
mqd in function update_mqd_sdma of gfx v12 and v11. I think driver will 
leave MES to decide how to use it, and it seems user selected engine id 
is still needed in gfx v1250. If driver needs to disable it, it should 
in function ASIC's specific function update_mqd_sdma, not generic 
function allocate_sdma_queue here.

Regards,
Eric
>
>
> Best Regards,
> Harish
>
>
>
>
>
> ________________________________________
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> on behalf of Eric Huang <jinhuieric.huang@amd.com>
> Sent: Monday, November 30, 2026 3:18 PM
> To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>
> Subject: Re: [PATCH] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation across engines
>
>
> Ping one more again.
>
>
>
> On 2026-11-23 09:49, Eric Huang wrote:
>
>> Ping ...
>> On 2026-11-06 14:25, Eric Huang wrote:
>>> Ping.
>>> On 2026-11-02 10:48, Eric Huang wrote:
>>>> ROCr picks a P2P SDMA engine independently per process, so many
>>>> processes sharing a GPU can converge on the same engine while sibling
>>>> engines idle. Use the existing per-engine sdma_bitmap/xgmi_sdma_bitmap
>>>> occupancy, already tracked across all processes, to redirect queue
>>>> creation to a less contended sibling engine when the requested one is
>>>> shared with another process or full. Prefers (in order): a fully idle
>>>> sibling, a sibling used only by this process, the requested engine if
>>>> it still has room, then any sibling with room.
>>>> No uAPI change: KFD never reports the allocated sdma_engine_id back to
>>>> userspace, so this redirect is fully transparent to existing callers.
>>>> Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
>>>> ---
>>>>    .../drm/amd/amdkfd/kfd_device_queue_manager.c | 147
>>>> +++++++++++++++++-
>>>>    1 file changed, 140 insertions(+), 7 deletions(-)
>>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>>> b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>>> index 7b2f6636ae0f..c8db35952e4b 100644
>>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>>> @@ -70,7 +70,8 @@ static inline void deallocate_hqd(struct
>>>> device_queue_manager *dqm,
>>>>                    struct queue *q);
>>>>    static int allocate_hqd(struct device_queue_manager *dqm, struct
>>>> queue *q);
>>>>    static int allocate_sdma_queue(struct device_queue_manager *dqm,
>>>> -                struct queue *q, const uint32_t *restore_sdma_id);
>>>> +                struct queue *q, struct qcm_process_device *qpd,
>>>> +                const uint32_t *restore_sdma_id);
>>>>      static int reset_queues_on_hws_hang(struct device_queue_manager
>>>> *dqm, bool is_sdma);
>>>>    static struct queue *find_queue_by_doorbell_offset(struct
>>>> device_queue_manager *dqm,
>>>> @@ -807,7 +808,7 @@ static int create_queue_nocpsch(struct
>>>> device_queue_manager *dqm,
>>>>                q->pipe, q->queue);
>>>>        } else if (q->properties.type == KFD_QUEUE_TYPE_SDMA ||
>>>>            q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI) {
>>>> -        retval = allocate_sdma_queue(dqm, q, qd ? &qd->sdma_id :
>>>> NULL);
>>>> +        retval = allocate_sdma_queue(dqm, q, qpd, qd ? &qd->sdma_id
>>>> : NULL);
>>>>            if (retval)
>>>>                goto deallocate_vmid;
>>>>            dqm->asic_ops.init_sdma_vm(dqm, q, qpd);
>>>> @@ -1923,8 +1924,125 @@ static int stop_nocpsch(struct
>>>> device_queue_manager *dqm)
>>>>        return 0;
>>>>    }
>>>>    +/*
>>>> + * Count how many of one physical SDMA engine's queue slots are
>>>> already
>>>> + * claimed by a queue, by any process sharing this device.
>>>> Per-engine slots
>>>> + * are interleaved in the bitmap with a stride of num_engines, i.e.
>>>> engine
>>>> + * "engine" owns bits {engine, engine + num_engines, engine +
>>>> 2*num_engines, ...}.
>>>> + */
>>>> +static uint32_t sdma_engine_busy_slots(unsigned long *bitmap,
>>>> uint32_t num_engines,
>>>> +                    uint32_t num_queues, uint32_t engine)
>>>> +{
>>>> +    uint32_t slot, busy = 0;
>>>> +
>>>> +    for (slot = engine; slot < num_queues; slot += num_engines)
>>>> +        if (!test_bit(slot, bitmap))
>>>> +            busy++;
>>>> +
>>>> +    return busy;
>>>> +}
>>>> +
>>>> +/*
>>>> + * Count how many of this engine's busy slots (per
>>>> sdma_engine_busy_slots())
>>>> + * are already owned by the calling process itself, by walking its own
>>>> + * (typically short) queue list rather than every queue on the device.
>>>> + */
>>>> +static uint32_t sdma_engine_own_slots(struct qcm_process_device
>>>> *qpd, uint32_t num_engines,
>>>> +                       bool is_xgmi, uint32_t engine)
>>>> +{
>>>> +    struct queue *cur;
>>>> +    uint32_t count = 0;
>>>> +
>>>> +    list_for_each_entry(cur, &qpd->queues_list, list) {
>>>> +        bool cur_is_xgmi = cur->properties.type ==
>>>> KFD_QUEUE_TYPE_SDMA_XGMI;
>>>> +
>>>> +        if (cur->properties.type != KFD_QUEUE_TYPE_SDMA &&
>>>> +            cur->properties.type != KFD_QUEUE_TYPE_SDMA_XGMI)
>>>> +            continue;
>>>> +        if (cur_is_xgmi != is_xgmi)
>>>> +            continue;
>>>> +        if ((cur->sdma_id % num_engines) == engine)
>>>> +            count++;
>>>> +    }
>>>> +
>>>> +    return count;
>>>> +}
>>>> +
>>>> +/*
>>>> + * KFD_QUEUE_TYPE_SDMA_BY_ENG_ID callers (ROCr in particular)
>>>> always ask for
>>>> + * one concrete engine id, picked with no visibility into what other
>>>> + * processes sharing this GPU have already claimed. When several
>>>> independent
>>>> + * processes make the same locally-reasonable choice -- e.g. each
>>>> one's
>>>> + * round-robin or recommended-engine logic lands on "the first XGMI
>>>> peer I
>>>> + * ever talked to" -- they collide on one physical SDMA engine
>>>> while sibling
>>>> + * engines sit completely idle, splitting that one engine's
>>>> bandwidth across
>>>> + * every colliding process instead of spreading the traffic out.
>>>> + *
>>>> + * dqm->sdma_bitmap / xgmi_sdma_bitmap already record per-engine slot
>>>> + * occupancy across every process on this device. Reuse that existing,
>>>> + * cross-process-shared state with redirecting preferred oder:
>>>> requested
>>>> + * engine not foreign-shared and still has room, a fully idle sibling,
>>>> + * a sibling used only by this process, the requested engine if it
>>>> still
>>>> + * has room, then any sibling with room.
>>>> + */
>>>> +static uint32_t pick_sdma_engine(struct qcm_process_device *qpd,
>>>> unsigned long *bitmap,
>>>> +                  uint32_t num_engines, uint32_t num_queues, bool
>>>> is_xgmi,
>>>> +                  uint32_t requested_engine)
>>>> +{
>>>> +    uint32_t eng, busy, own, slots_per_engine = num_queues /
>>>> num_engines;
>>>> +    bool requested_has_room;
>>>> +    int fallback_own_eng = -1, fallback_any_eng = -1;
>>>> +
>>>> +    busy = sdma_engine_busy_slots(bitmap, num_engines, num_queues,
>>>> requested_engine);
>>>> +    if (busy == 0)
>>>> +        return requested_engine;
>>>> +
>>>> +    requested_has_room = busy < slots_per_engine;
>>>> +    own = sdma_engine_own_slots(qpd, num_engines, is_xgmi,
>>>> requested_engine);
>>>> +    if (own >= busy && requested_has_room)
>>>> +        return requested_engine;
>>>> +
>>>> +    /*
>>>> +     * Single pass over sibling engines: return an idle one
>>>> immediately.
>>>> +     * Otherwise remember the first sibling with room, split into a
>>>> +     * same-process-only candidate and a general one, so a fallback
>>>> that
>>>> +     * is merely shared with ourselves outranks one shared with
>>>> another
>>>> +     * process.
>>>> +     */
>>>> +    for (eng = 0; eng < num_engines; eng++) {
>>>> +        uint32_t eng_busy, eng_own;
>>>> +
>>>> +        if (eng == requested_engine)
>>>> +            continue;
>>>> +
>>>> +        eng_busy = sdma_engine_busy_slots(bitmap, num_engines,
>>>> num_queues, eng);
>>>> +        if (eng_busy == 0)
>>>> +            return eng;
>>>> +        if (eng_busy >= slots_per_engine)
>>>> +            continue;
>>>> +
>>>> +        if (fallback_any_eng < 0)
>>>> +            fallback_any_eng = eng;
>>>> +
>>>> +        if (fallback_own_eng < 0) {
>>>> +            eng_own = sdma_engine_own_slots(qpd, num_engines,
>>>> is_xgmi, eng);
>>>> +            if (eng_own >= eng_busy)
>>>> +                fallback_own_eng = eng;
>>>> +        }
>>>> +    }
>>>> +
>>>> +    if (fallback_own_eng >= 0)
>>>> +        return (uint32_t)fallback_own_eng;
>>>> +
>>>> +    if (requested_has_room)
>>>> +        return requested_engine;
>>>> +
>>>> +    return fallback_any_eng >= 0 ? (uint32_t)fallback_any_eng :
>>>> requested_engine;
>>>> +}
>>>> +
>>>>    static int allocate_sdma_queue(struct device_queue_manager *dqm,
>>>> -                struct queue *q, const uint32_t *restore_sdma_id)
>>>> +                struct queue *q, struct qcm_process_device *qpd,
>>>> +                const uint32_t *restore_sdma_id)
>>>>    {
>>>>        struct device *dev = dqm->dev->adev->dev;
>>>>        int bit;
>>>> @@ -1995,7 +2113,9 @@ static int allocate_sdma_queue(struct
>>>> device_queue_manager *dqm,
>>>>                kfd_get_num_xgmi_sdma_engines(dqm->dev);
>>>>        } else if (q->properties.type == KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {
>>>>            int i, num_queues, num_engines, eng_offset = 0, start_engine;
>>>> +        uint32_t requested_engine;
>>>>            bool free_bit_found = false, is_xgmi = false;
>>>> +        unsigned long *engine_bitmap;
>>>>              if (q->properties.sdma_engine_id <
>>>> kfd_get_num_sdma_engines(dqm->dev)) {
>>>>                num_queues = get_num_sdma_queues(dqm);
>>>> @@ -2008,16 +2128,29 @@ static int allocate_sdma_queue(struct
>>>> device_queue_manager *dqm,
>>>>                q->properties.type = KFD_QUEUE_TYPE_SDMA_XGMI;
>>>>                is_xgmi = true;
>>>>            }
>>>> +        engine_bitmap = is_xgmi ? dqm->xgmi_sdma_bitmap :
>>>> dqm->sdma_bitmap;
>>>> +
>>>> +        /*
>>>> +         * Treat the caller's engine id as a preference, not a
>>>> mandate:
>>>> +         * redirect onto an idle sibling engine if the requested
>>>> one is
>>>> +         * already shared by another queue. See pick_sdma_engine().
>>>> +         */
>>>> +        requested_engine = q->properties.sdma_engine_id - eng_offset;
>>>> +        start_engine = pick_sdma_engine(qpd, engine_bitmap,
>>>> num_engines, num_queues,
>>>> +                        is_xgmi, requested_engine);
>>>> +        if (start_engine != requested_engine)
>>>> +            pr_debug("SDMA engine %u busy, redirecting queue to
>>>> idle engine %u\n",
>>>> +                 requested_engine + eng_offset, start_engine +
>>>> eng_offset);
>>>>              /* Scan available bit based on target engine ID. */
>>>> -        start_engine = q->properties.sdma_engine_id - eng_offset;
>>>>            for (i = start_engine; i < num_queues; i += num_engines) {
>>>>    -            if (!test_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap :
>>>> dqm->sdma_bitmap))
>>>> +            if (!test_bit(i, engine_bitmap))
>>>>                    continue;
>>>>    -            clear_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap :
>>>> dqm->sdma_bitmap);
>>>> +            clear_bit(i, engine_bitmap);
>>>>                q->sdma_id = i;
>>>> +            q->properties.sdma_engine_id = start_engine + eng_offset;
>>>>                q->properties.sdma_queue_id = q->sdma_id / num_engines;
>>>>                free_bit_found = true;
>>>>                break;
>>>> @@ -2392,7 +2525,7 @@ static int create_queue_cpsch(struct
>>>> device_queue_manager *dqm, struct queue *q,
>>>>            q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI ||
>>>>            q->properties.type == KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {
>>>>            dqm_lock(dqm);
>>>> -        retval = allocate_sdma_queue(dqm, q, qd ? &qd->sdma_id :
>>>> NULL);
>>>> +        retval = allocate_sdma_queue(dqm, q, qpd, qd ? &qd->sdma_id
>>>> : NULL);
>>>>            dqm_unlock(dqm);
>>>>            if (retval)
>>>>                goto out;
>
>

