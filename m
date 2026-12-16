Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0438D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lai4/YV/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78DA51129F0;
	Wed, 16 Dec 2026 15:08:50 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011061.outbound.protection.outlook.com [52.101.52.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBA931129ED
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:08:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dMwqEiceEJ+NCxUpHkCByEcgxVGwPnmKVIgXeZGE2Jfy4wvJUh8D3l+T14eaIuDUWn8yNr/G2p23+fyXUCNTOJFjSwel649IFgeEW9JNrveK8xHPwJf33qimXqY6tMRfUmEvGSo4GB6iSAshRu2VJtSSVSrwFZOuC25YgiwPp4e+QAXsGtDyt77s2akW45UezoRgSWItrFumVqjxKf4bPoAN+MfnPoB0XEyOqHttEBHwvcDD7boChXJUq5MW8fK5B4kdjIiBNB0qWoS5p66FSIq2u7ytUkfsbetcDLouQJs1y5oqy9aF8ft4NPCOTIaJVTHuaVYVkKw/21iEDGglPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DW+G2flz9mKQ7rWOEmHEx++sySvpjC0qHER81qFDGlY=;
 b=VahQWoK3jyjlRO/CuYu8chGbGB1oy0Ta2xvd4QexFRRlEmp54tFEjdvP8n/T7hLY4Tz4xfO+bEpJ9ERgtRUa9p2nG2NQxNoXJUhJoW7vxpaPl+wsfaHI8E3Sn8QuAOFDHPTmvUIB3Wv3xW8OLY7PF9b9i3EZlIowmdfPdx+hBA9xUcg54Emu1fg6M1OBOOiUlSbLrxr0wGRFS/FOMhvoamBwlwvcdDlRkZhRVwrJrG/ioA2kgKUzt7CScb9+g8d92aFtaVYD8Zx6jgdLgRWogORyBRDDYOjOHasvQ6NpO31XkEFT867UomjVhXXYiarlwsaNlAiKNSaqTfLLsb2exA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DW+G2flz9mKQ7rWOEmHEx++sySvpjC0qHER81qFDGlY=;
 b=Lai4/YV/1SKlgiLfrkLznMP2IWWcDRSi8xIsScqSHPp6bvjnM4qlQrlJb/7JAS20x9TB5bQbPLcaLGEL5Vwjfc1I6QnXQzacM/EFBtHnzkchp5pmsZgghlShgMfKPjHuvAoHtvFKqUL0OZFrWCNuHJ/yWXyPwsWsG0+XS5yj598=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8558.namprd12.prod.outlook.com (2603:10b6:8:187::22)
 by SJ2PR12MB8953.namprd12.prod.outlook.com (2603:10b6:a03:544::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:08:33 +0000
Received: from DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422]) by DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:08:33 +0000
Content-Type: multipart/alternative;
 boundary="------------JlfxlscMhZ997mM7SIEDABwk"
Message-ID: <b05df48e-9691-4f3b-9b9d-782e48d2a0b0@amd.com>
Date: Wed, 16 Dec 2026 10:08:31 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu/userq: update the PMC setting on preempted
 compute queues
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Christian Koenig <christian.koenig@amd.com>,
 James Zhu <james.zhu@amd.com>, Zhu Lingshan <lingshan.zhu@amd.com>
References: <20261215012737.1396348-1-Jesse.Zhang@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <20261215012737.1396348-1-Jesse.Zhang@amd.com>
X-ClientProxiedBy: YQBPR0101CA0303.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6d::14) To DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB8558:EE_|SJ2PR12MB8953:EE_
X-MS-Office365-Filtering-Correlation-Id: e3229e76-3e62-4ac8-34f7-08df5b867350
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|8096899003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: N+o1VOOmsGv6soX6/4NDD4w/xEY5MtV13p5asBDKumBuZziUm7/O8JmbUPxxcZB4kNO4/fFHl2Yz4Zl0ejaaS1hsIc3M2SYxc6CGn2qEEFjqF1g2MfJ7R4X8dTOPLG2K6AvpCzyE57KWSBGeKJJu5SlRrjTSbEowtOBoT5+iAJemAz3VfwHvGgJHlMi78Dhxy7tW7otiTnVXzDFpv58YcOCnaYQdO96dqXeD7cT8IN9vLppMyZGw/CEo5q7lkONGruwovNWqMsWlKUa12adEmk+i6+Ghli8XOl6zeDrNr/vx2o3t+/BJxjtGR+/cAPXqOqUj5XvA6z/GRl9umxgJh0Rb8aUzbubKhlB2m4iSRijsFnNlMOL6tvst3ia3Khak3FX/IZnKBJWpAbG0NZsu/8T9fc0UOLl5Eu8i3+uxs68eKqvcTgpN39ZUEfvbtSQ109CAVsKn8cFACEnjdbbQewXAaruU//vj+9eRSr5ALW5+c2ojLmDarMy1mXQIzjg/8IX61aFHxXjsORBOppUXWR6RgESIHw/wrgPOjX+LH/C9JfwaLbGBv7OiMr+0UXlmQilW+WDwgU0khQ72VWtVcvBM6HxtpxHYyavfBq9dNyBTg+niJzF599pJDDrJPKzK4mwOEpoBeNEUoNgjupcO2zgbKMSkW4Jp+3lFoUNtG/A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB8558.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(8096899003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXdubEk2cm1XMEdqSHdDSGdmTFNDTDhqTEhQTVk3cU5hbXN0NnU2NlJkY3U2?=
 =?utf-8?B?ZTdIa2xpT2tGclZRazllUGI5dG9KOGJMVFNicEhuZ0g4NFBDMEVYRFpDaGky?=
 =?utf-8?B?WGFXbDFPQXI3cTNXVStzSGZqVXZVWU1sWk5NdUpGcmZTem1GYTQvS0J6eEVH?=
 =?utf-8?B?L2pPSlNybVE2SG5tUG9GUExCVTQvRno1THhUVzlKL0FtcWU0Z2dKLzR0cGlB?=
 =?utf-8?B?MFdsa2xwZzVQOXB4M2hMTG5VMHQ5aDhBWktIL0NLNzlTZnRJTmYvZHNmUUU1?=
 =?utf-8?B?RnpSbFkyU0hpalhFQWdXc0tRRTRWQkk0OE50T2ZvUW83dDFocmtjUUp2TUNm?=
 =?utf-8?B?SENqRlBqaUtGcDhCUzZYUzFCc2RCWU5RRlF6SnVFOVQyZ29iUmhFZjMzYXl0?=
 =?utf-8?B?aThIdXhhUHUySy9ONjRYeDdjQnJJSWlQT3laNGFCclNPTzFyenNVZzZVeFNa?=
 =?utf-8?B?L1YzYjlVdWoxSThzdVd3allLaEYwemNkZ2dRTy84YmpTUWVzOEwzWFk3OGRJ?=
 =?utf-8?B?N2t1Sy9WSER2b09OK01kdithbWsvTFdmZ2FVREVCaDJMdTVQM3g2clYwakhs?=
 =?utf-8?B?cmhCSTVIc1U5Zjd4bHpzbnJHWDFBNStYakljZGlpOUhrOGRUajJINkJxbjBs?=
 =?utf-8?B?d2wyRkhUQ1EzZkRLUmhUMVhtK0Nyd2h6YnBoTHJGMTg2RnJSVmc3U1ZDMHRp?=
 =?utf-8?B?YU12M1RQL2Q4QXRMVWRiVUp2K3EvTWlTNFc3Q2prWm1FRm1IQ2w3djJ1TXZZ?=
 =?utf-8?B?dXpkNUNtSEpQSGtoWWdTeGt1U1R2dm42d1loSitDRzZ3d0QyenBpSTI4akJJ?=
 =?utf-8?B?WVZsaXZUS010STlENnVtWFEwK0VEa0F6Y1B3cXBtYjZlZEFkei9WNHVWWmlU?=
 =?utf-8?B?c1d3dnZ2RlZ0OWZtLy81N3RKZzFySEZ6bTl4TUowZDA0U3hFU0RvWkVzU29Q?=
 =?utf-8?B?eHZDb3hiZERMclVlTFhjdE5ubHVzcXZBc3M1TnJoWnBYZk50WjFsODk0bERF?=
 =?utf-8?B?VmJwSzdZekdOMnM1QTFGNGozcGtLUWVEWjlDVDZXQTh1NTk5QUl4YjFYR1Np?=
 =?utf-8?B?YXJabUNUZmJqVFUzbFJyTURwZGVRVTRESnF5RmlvKzlRVFY0T3RHMGNtK2hI?=
 =?utf-8?B?SE1TcUJBT3gwMVEyN25JNVlGaFU1Syt6YytoNlVMSGlLS3Y3Rlh1KzdYbTZG?=
 =?utf-8?B?NFpJWHlwZDRrVHJTT0NsNkJyMmswS3FpZG93bzFJNUo0WEVpSFk1N1JoVVBs?=
 =?utf-8?B?Z0paUWY4NjV2cHgrTjM5d3pKZnFSSERKZjBtQ25pMTFqZkJSNnlmMVJVK3R5?=
 =?utf-8?B?TWpTaTBqL01rN1FCMTU0Sm94MlAzWkZSeXpCdHVtRXo3N0NXVDNsQjlENFRP?=
 =?utf-8?B?VzBPa3diWklSV01XZDhSSC94NUROcWkrL0VkZUZlTlNrRnFCakt4QnJNdElO?=
 =?utf-8?B?dFlQelp3WUdiVmlxYXVYbXg4UXozSDBka05Fb0tNVWsydGtqZWlGa0VVTUpY?=
 =?utf-8?B?UFhYdWNGY3NPazZhaEtLSnVhOVhiOGdyVnhSVE4zbUNlajhRdk04bFdmVEk4?=
 =?utf-8?B?cXA0RlgrR0VGSXRTUlVMTndwZmZOTHBERjNKOTN5NmF0bFkrdWdpeG53Y014?=
 =?utf-8?B?dUcxNEhTc0lxY0NDblVXd3dLbXY2dVR0L2tINVR2aURvQ3R6MVA3Y3NXQnhM?=
 =?utf-8?B?MWJSb3lUK2NtUi92dkY1ZUYxZldVWWF1cXlyWFRPS2pOMU9HajRDemZ2ZnpL?=
 =?utf-8?B?NlRNdWJFZkRoVHFJZ2VnRXNzMTFvM3BLcDg1SlRIN2FiTGZXK05TM1ZhcFlV?=
 =?utf-8?B?dndvbGx0UkMwMmhzMDNKamVoRDdNdDF6Zi9DblJxaTc1WmRYbmFDY1hrdE5J?=
 =?utf-8?B?QkJBcWU5RGtZZGtYdFNSYm5lYUllTXAyaElaV0Qza0JPMnl4R0FVaGdkUjRs?=
 =?utf-8?B?eWlCQUMzbWhWdFp3OUVhZzVOdUJBK09nbEpicG5GOTNubkcxZWFCVlNhUW82?=
 =?utf-8?B?dk4zaExUbkhzV1JmZ2ZYMGc5NFJaWHhyUDBBVURES01tU3pEK091ZmdRbTRj?=
 =?utf-8?B?VzNDdEhpM0dXV0RleUN6YnpJMER5WXUrMW8rdTR5VDVyclhhb29QL1RGR0xx?=
 =?utf-8?B?U3JyUldQK1BRZzdoaHVDTXJaUS8wUzZCWnpqRzVvYTA1S2xrNE5OUGJtMkFs?=
 =?utf-8?B?bTQxNmtDUkV3alh5cEZxS0V1ZmNoSWVrbXl0L01KUkpXcFAyeVVjYjFSRm9L?=
 =?utf-8?B?ZzBuQmxTRzZtTjhGMGR0empoTkdTT0RlbEhkck9ab09CNllnaGtxbzYzL2Ry?=
 =?utf-8?Q?9IorC5Knzz5mQ6SCwf?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3229e76-3e62-4ac8-34f7-08df5b867350
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8558.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:08:33.0119 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4XCwPRGdWMb5rtghZQeOiBn4qZDp8J8GLdw/kvRslmhvCJwo9XOOnRVxoX9zsfoH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8953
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------JlfxlscMhZ997mM7SIEDABwk
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

ThispatchisReviewed-by:JamesZhu<James.Zhu@amd.com>

On 2026-12-14 20:27, Jesse Zhang wrote:
> A compute queue can be preempted while the profiler changes its PMC
> setting. Include it in the existing MQD update so that its next gang
> resume sees the new setting. Leave the queue preempted until then.
>
> Cc: Zhu Lingshan<lingshan.zhu@amd.com>
> Cc: James Zhu<james.zhu@amd.com>
> Cc:Alexander.Deucher@amd.com
> Cc: Christian Koenig<christian.koenig@amd.com>
>
> Signed-off-by: Jesse Zhang<Jesse.Zhang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> index 1aa638fb4578..b3d7275631b2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1793,7 +1793,8 @@ static void amdgpu_userq_set_perfcount(struct amdgpu_usermode_queue *queue,
>   	mutex_lock(&uq_mgr->userq_mutex);
>   
>   	if (queue->state != AMDGPU_USERQ_STATE_MAPPED &&
> -	    queue->state != AMDGPU_USERQ_STATE_UNMAPPED) {
> +	    queue->state != AMDGPU_USERQ_STATE_UNMAPPED &&
> +	    queue->state != AMDGPU_USERQ_STATE_PREEMPTED) {
>   		drm_file_err(uq_mgr->file,
>   			     "user queue %llu is in state %d, skip it when updating PMC\n",
>   			      queue->doorbell_index, queue->state);
--------------JlfxlscMhZ997mM7SIEDABwk
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>

</p>
    <pre style=" margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;">This<span style=" color:#c0c0c0;"> </span>patch<span style=" color:#c0c0c0;"> </span>is<span style=" color:#c0c0c0;"> </span>Reviewed-by:<span style=" color:#c0c0c0;"> </span>James<span style=" color:#c0c0c0;"> </span>Zhu<span style=" color:#c0c0c0;"> </span><a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a></pre>
    <p><style type="text/css">p, li { white-space: pre-wrap; }</style>
</p>
    <div class="moz-cite-prefix">On 2026-12-14 20:27, Jesse Zhang wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261215012737.1396348-1-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">A compute queue can be preempted while the profiler changes its PMC
setting. Include it in the existing MQD update so that its next gang
resume sees the new setting. Leave the queue preempted until then.

Cc: Zhu Lingshan <a class="moz-txt-link-rfc2396E" href="mailto:lingshan.zhu@amd.com">&lt;lingshan.zhu@amd.com&gt;</a>
Cc: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:james.zhu@amd.com">&lt;james.zhu@amd.com&gt;</a>
Cc: <a class="moz-txt-link-abbreviated" href="mailto:Alexander.Deucher@amd.com">Alexander.Deucher@amd.com</a>
Cc: Christian Koenig <a class="moz-txt-link-rfc2396E" href="mailto:christian.koenig@amd.com">&lt;christian.koenig@amd.com&gt;</a>

Signed-off-by: Jesse Zhang <a class="moz-txt-link-rfc2396E" href="mailto:Jesse.Zhang@amd.com">&lt;Jesse.Zhang@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 1aa638fb4578..b3d7275631b2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1793,7 +1793,8 @@ static void amdgpu_userq_set_perfcount(struct amdgpu_usermode_queue *queue,
 	mutex_lock(&amp;uq_mgr-&gt;userq_mutex);
 
 	if (queue-&gt;state != AMDGPU_USERQ_STATE_MAPPED &amp;&amp;
-	    queue-&gt;state != AMDGPU_USERQ_STATE_UNMAPPED) {
+	    queue-&gt;state != AMDGPU_USERQ_STATE_UNMAPPED &amp;&amp;
+	    queue-&gt;state != AMDGPU_USERQ_STATE_PREEMPTED) {
 		drm_file_err(uq_mgr-&gt;file,
 			     &quot;user queue %llu is in state %d, skip it when updating PMC\n&quot;,
 			      queue-&gt;doorbell_index, queue-&gt;state);
</pre>
    </blockquote>
  </body>
</html>

--------------JlfxlscMhZ997mM7SIEDABwk--
