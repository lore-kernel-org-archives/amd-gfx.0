Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061FE606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 18:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tQvnJKog
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9482010E99A;
	Tue,  1 Dec 2026 18:34:33 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012042.outbound.protection.outlook.com [52.101.53.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B34AD10EA3D
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 18:34:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VJifvCVRHzCXZ4sPNini7yd549n1wm3OJmrJB3POcVm+62zlBAbeqlkohddNo6iCw88KvaKX8HPLjeNYLufBPf7eJoaDAHTYT99Z12bVXwPBLuGkzqcscb4R9WZQTS/9mHF/4WznOCMwP+0pbtKjBA9GnT28adi5eQTBrd2MkbPZKzc92ELZSuCy+9GXcLbnLRfvtf5VG1HWTws6Aeg3YgQ/pN7Cfg/FZ0gE488ic715/VHyQ5qkf2bu8IjOuP1WqmZehebcUe14mGhQiMYhfEdF/SSRSckfojup4PEcoYytg60FYYUvW3NB0Bye4yTzgwYfmtFh06UttPyDQQUQDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=duP5jJ2Xdc8eEXQgqciN//dx3YXfG5zJd4+R1jZRtEs=;
 b=E9bTR0r2926A3AldOOOZQfYvdrRQg8cAAfizyIEGySM87D879RrCjYs/BiLvaC2ckDVUJuy6RPZxUwV6mqNy6gb78gkKm1asauYClZibV7LUH1SYpKObdTIWS+CExKP6zkcf3xA3x8velQ+EN3C+RrpMSTzgbx4MKJvQsMGxh0JBux9wrhmFuzvnzjajJuOvIm8Tp8PsH3Z2jC7IiN4KmyquZlPWAQqCJWWq7yWw4me/xslkTlyZzQBwxZj+HMETCbgLzJutpZ1l9JvHkqTwoq7cbEBNttyK/0L06qc3EPAanDbcT6xH3NXCvIh/4f3Yg/XeigsLcV4BjFNPw1Ndbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=duP5jJ2Xdc8eEXQgqciN//dx3YXfG5zJd4+R1jZRtEs=;
 b=tQvnJKoge0sWJZIst7ebV2iUDmO/jbpoXb0Bel+3wDH9bmmhYDc5hf48nbsroEkYfmkFB9rzlMLBjQ8eM1i+CAQgGQHMgMFUkjXNQQLV1tdoQp1OsNgHdzutsPfMTU8rdQxORFzAVIacW0k2AGLZgByy6UU3X7P2WSXm3iNG1FM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by SN7PR12MB6790.namprd12.prod.outlook.com (2603:10b6:806:269::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:34:20 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 18:34:20 +0000
Message-ID: <f88d4d56-bb53-425e-adf9-a4cfccbd8476@amd.com>
Date: Tue, 1 Dec 2026 13:34:17 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdkfd: only fence and flush the devices whose
 queues got suspended
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com
References: <20261124014659.1942298-1-Jesse.Zhang@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261124014659.1942298-1-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0129.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d5::23) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|SN7PR12MB6790:EE_
X-MS-Office365-Filtering-Correlation-Id: 239260f1-fd9f-479c-1563-08df4fd9b68b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: jrEhkFZLOVSc1MUb5um72VG4igexKT/W8R0nnL7fOCetg5bdCqdsr0bG3D7d0hKTYt5VZVq9zuAE85LdoeufQ2q0/Pac7kYVT4/WhrBVd/KwV8305tTyhp1tFofJhz4wm/wAenDC2cZTebv1nNrwaxSOn4hNWngaGZZyXAaZV8ScW7FhxtfT97LP8eWC/WUz+L/+4Ml7Vac0ao50EH0aPvOMRHEk7kjkaPSUDXewmVVHyEPgi10DcU4rSW2+pxXXa6bTYY09qh43krHrOpSYZ/0H50aLmijoheyGGEXidUiDSl1NUaziohaB9HfpCVdP/Ew+D1eUgVaI4vrRbrWd83tHzqqbP9FkVOxwWOAR7R0Ls315v0+ewmN4Se0bA3qklPu2CsGdk0tlsh1wXaE4sFNt31GilzADWS1i5GjGk068ntJcaddmZrvSOojV9LMdsFwPxXzQNQJTpjC/fl3c+/6xpCC/6yfCR08Zit0wVQ4SK0TGwSCyLrK2sQJKx9buODiEORpE6gUIVbmXEvo64AN5PUXUVF1QuVZcXdUkdag1hSxb66l7Qghh/hd+YaRIpwUqSOWZYAHLOgjVJJM/tVjMJgCTK11mC6Gxd0IiKtP1Fzpf5/HGLFKMWHEmoeBYMNd3ax0+ECx8xCso8fKHGnASsdo3QY1OTJH9eE7/ITY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEs2MGNJN2lYS0ZrODNGTm5KSE5BOUtWU292MExvdEUrR20wd2MwYWVzMHJQ?=
 =?utf-8?B?bVNKbVc0cEQycHRqSndwNmJScng2ZnpIanlxYmo1YzJJV2Z2V3Z4c2NjOTRW?=
 =?utf-8?B?c2Q0Q1FUMnYrUVNEbDR5YktpVHFZVGN6MTBiS2RIM2ZkVldhbTJia0dyem5n?=
 =?utf-8?B?K1hCOHBZWVV2MUdQRm54REVNK3UyRzlBRDFjV01pUStMTlpNUGRyN0hsbWM5?=
 =?utf-8?B?NlNJd2RVQkV6TThMOTExQ1B0bi9aNFk4cE85QzYrRksxSkkzYWhYbktvam9J?=
 =?utf-8?B?ZlNjTnl0OUdRODVoYmhINWFIeWdaRWJydUJmRmQ3REJER3dNQW9BWkFKS3Ax?=
 =?utf-8?B?d0x6SGFoaEUvOEtJWU4vOEFhaGZKcTRNMk9EL3FwcGE0RnI5VE9mc25zTU9P?=
 =?utf-8?B?WEFtNlRpRC83V3FyQVExaHNSczg0TmtJLzA3NWZTeTdzRlV3QnhKTnY4S1NX?=
 =?utf-8?B?K29LQ3BBdjNvNXhEVkFxMDRKOUE3OXpjZXBIbGRzL3owaFkyZ01yYk84NWN5?=
 =?utf-8?B?dFJqZ0lrMW1RUXBzOUM5VTR1U2VkNWUzTTNZcnM4SVFkbDEzbys2UThpVzcv?=
 =?utf-8?B?K25lRmJDM0RKMVlxWmRrWCtoWkZQcjZ5R1FJT0szQ2JCbEtaR3FFUmFSaVhP?=
 =?utf-8?B?WmU0b3I4SmJSWXdHZkNYTkYyMWNHVko4aVhhVnpsamEyQ0V4cm5XcGVhOTBz?=
 =?utf-8?B?V0VsQ1BUdTR4WTBadzlQVlJvQ3RQdit6cTlqd2Y0OE13YUVvdVR5dzhTMU82?=
 =?utf-8?B?U3cvZlkreEpVWUE3RExVQnpEckRiVVRCajE1K3ZHMjA3eWNUY05KYzZreWZN?=
 =?utf-8?B?Q1V4S3RuaGtrSmhzVjFFNmtvYUl0eE5GcUZlNUtTZUZFMFUrSUZONTJFT3VE?=
 =?utf-8?B?eEp3THZ1eWovRkt5bWVkNmtxUVZ2MXJId2pIdkpCNVRWMjNkalE2TjB5RVlz?=
 =?utf-8?B?Qmk2N3FhVlovR01BNXpsREpOVnBrK3JBMnQxMkR3UGx2SlByVUhWVXRXZFBq?=
 =?utf-8?B?Skcwd0piTTVGUlYzSXAxY1BJcjdnUTU2cjVnekdDWU1UVjdXT2pFMGFTVTFu?=
 =?utf-8?B?VDhwZEJ1Nm50L1A5ZWEwRFFEMnZ6Rlo3bythN3FuMzlYUThWSmI2NW4yanM4?=
 =?utf-8?B?REV0ZGF6M3hRV05lazN6b3NzRnBkaVZNOUNRdXFwazNGNWF4KzNsc2MxbnI3?=
 =?utf-8?B?M2VQTkxwc1ZMaHM3RGlwYW8xNEJEem1iZGw2YUFYM1U3ZXJGZEcrelE5Skpi?=
 =?utf-8?B?V2M1YkFmQ05SY2wwSkNDUUlscXAxbk0yVzlaQjN5SVM3eUFlSVJxNnVGZDhV?=
 =?utf-8?B?L2RoOUk1UnY0NFlNclNET2dNYzg2dGsxemtpWEpVRzJkVEwwMVJEenZ3c3V3?=
 =?utf-8?B?WWhTWmZQdW1iNlM2bWNiM0dzTlcvNTFGRHdFWE5NSFBmRktDK0dXZkFqTEFn?=
 =?utf-8?B?Q2x1MjkrTElDNDVOOE81elQ5MEtsaVAybFlTeGJkYkQ5UkZCVmp1UGtrOElZ?=
 =?utf-8?B?by9pMW9XYm5velpWYmsrK09FVlVTR0ZleU1aZTFkdk1lS3ZWbmxhZGZHNWQ4?=
 =?utf-8?B?OUJETUlxeVVhZDdxZStQWGU1alByRWIyWlI0RlppYVptSlZxZW41NG44ZW9V?=
 =?utf-8?B?UkFXS2hNVDNtSDBTK0xXWWZsekNscVFrdGlxbmRYZE1hZkVkMjEzaitoY1VI?=
 =?utf-8?B?V29XYmJON1A0YXp1SGZvNFkwY0lST2tsMW9MdjFFdnFCQXFPVG43MnU1Rno1?=
 =?utf-8?B?L2s5ajVPT3V3aXNxM29DeHkwWDRERyt4MFArQ0VQWUx4aFFVNmc5ZnY5QjVR?=
 =?utf-8?B?NzRidFY4NXlTU3NuVFhJa2R6K09rL2phNm1nWmd0Tnp0YkJ0NnBtZ1BISkEr?=
 =?utf-8?B?aHN1THRMcFdsTGgvNVFxTXFVSE9DVEY4SzRrbXRwa2k1UVlFa3U0WTl1TXE2?=
 =?utf-8?B?ZDc4c0JMeXdhTExYZ2d6NVp0bEZlWmdmQXBhM3Vzb2t2WUh0QVdEd1pxUDhy?=
 =?utf-8?B?bHo5aElzVU9KR2tUN1h0Nzd0dExMWlZxYUdmWkRXQS9saElnbmpQYTBoMlY1?=
 =?utf-8?B?aGhsWnN2ck1BdVNobiszRko0TWx2Zm5GN2lPVy93U2FLOHdYWkswZDZVSGxt?=
 =?utf-8?B?TXdvKzdhOGlVZVN4QmdnSjh2TFBqUStTUksvcjladFlpeGFxRUNCcnZ6cXR4?=
 =?utf-8?B?ZUJ5QThNQmdEOHVoUkNzZlRxVHNIOGROaCtIeWRQdjJuUTRqOU5lV0I3YmxF?=
 =?utf-8?B?VHpSVTV5R21oZUJtdllUaHJuN1NRRE5UajA4azJtYnBxR1JLMzFzcGtISkcw?=
 =?utf-8?B?eTU5NE14cy9YZTFOK1hrUmprOHJVcTFnV2tVQXBQSDdZZ3BoOEhwZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 239260f1-fd9f-479c-1563-08df4fd9b68b
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:34:20.2139 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ltpCNm9Kx/V0cQVPrQ4DJMEK5tMiFZ1vuxJvY6attgCMhiEJsjifjTaVKO05rkUtB2r5xDlbeTUxVngG5Wbglw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6790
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

On 2026-11-23 20:46, Jesse Zhang wrote:
> suspend_queues() uses total_suspended to decide whether to issue the
> debug memory fence and TLB flush. Once a queue has been suspended,
> later devices can therefore be flushed even when none of their queues
> were selected.
>
> Use per_device_suspended for both MES and HWS, and only fence and flush
> a MES device when its count is nonzero.
>
> v2: count in per_device_suspended for MES and HWS (Felix)
>
> Suggested-by: Felix Kuehling <Felix.Kuehling@amd.com>
> Fixes: ff114e705d6a ("drm/amdkfd: Add TLB flush after MES queue eviction/suspension")
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>

> ---
>   .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c    | 12 +++++-------
>   1 file changed, 5 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index b5d7d13f31a5..6381702e00bc 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -3952,6 +3952,7 @@ int suspend_queues(struct kfd_process *p,
>   		struct device *dev = dqm->dev->adev->dev;
>   		struct qcm_process_device *qpd = &pdd->qpd;
>   		struct queue *q;
> +		bool is_mes = dqm->dev->kfd->shared_resources.enable_mes;
>   		int r, per_device_suspended = 0;
>   
>   		mutex_lock(&p->event_mutex);
> @@ -3965,7 +3966,6 @@ int suspend_queues(struct kfd_process *p,
>   
>   			if (q_idx != QUEUE_NOT_FOUND) {
>   				int err = suspend_single_queue(dqm, pdd, q);
> -				bool is_mes = dqm->dev->kfd->shared_resources.enable_mes;
>   
>   				if (!err) {
>   					queue_ids[q_idx] &= ~KFD_DBG_QUEUE_INVALID_MASK;
> @@ -3973,10 +3973,7 @@ int suspend_queues(struct kfd_process *p,
>   						q->properties.exception_status &=
>   							~exception_clear_mask;
>   
> -					if (is_mes)
> -						total_suspended++;
> -					else
> -						per_device_suspended++;
> +					per_device_suspended++;
>   				} else if (err != -EBUSY) {
>   					queue_ids[q_idx] |= KFD_DBG_QUEUE_ERROR_MASK;
>   					break;
> @@ -3984,10 +3981,11 @@ int suspend_queues(struct kfd_process *p,
>   			}
>   		}
>   
> -		if (!per_device_suspended) {
> +		if (!per_device_suspended || is_mes) {
>   			dqm_unlock(dqm);
>   			mutex_unlock(&p->event_mutex);
> -			if (total_suspended) {
> +			if (per_device_suspended) {
> +				total_suspended += per_device_suspended;
>   				amdgpu_amdkfd_debug_mem_fence(dqm->dev->adev);
>   				/* Heavy-weight TLB flush after MES suspends queues */
>   				kfd_flush_tlb(pdd);
