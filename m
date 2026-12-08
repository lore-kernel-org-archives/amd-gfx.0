Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB2E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 21:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=byWEBPRL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 654FA10EB5B;
	Tue,  8 Dec 2026 21:40:30 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010029.outbound.protection.outlook.com
 [52.101.193.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B3CB10E72C;
 Tue,  8 Dec 2026 21:40:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OyDNAL9bMoE/tl02BGJrtSxKtIpf0B4IL6winrjfwFAKTDEZoAaGAJLAYged7dWt/MhmpZeLJyB7ItG9JG+vzjR1irClm3tReigrbQlochcn1dHfPa4gGJPbUSS16RmgGZch1gNPwvWbul+GZJ6qhEHW3KPchFrnWY8l/Ms/hL2i5RU9JDPum3LRAfHBFiwxqqmqljGgDIGybTEGwOeEb+VRkLtfEtWe7Lt3drZ1oozZEkYgs9vdHXYg2sm/n5bOov+G8MNNqWkqll6B6dmZV+NdLDbKeg6LZvzyDLzBRbAROipAqpQMEKg54PaP3v+Imh3NuRtZLIkOYBQZ3lP3mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xl9hZAdEE08+4rauivz6ATrRNsmeDxBLOhtjcyjskmE=;
 b=awo/G8R3YaNr7goPxhSdD7EslGbgjlAzbusQFRgMNr8LCdD/ype0dX5B3uJb6N4U5zukzp4dX693lGlDXbfpM7nk/F3ne7XJ86ZsuC301+awH2Z5eDptmxiSR/BPHtKZbvHbBUWWXmvS+jYN1NMQcpmIwAleeuOIBT5FYp6GQYoXOKNLb7Nn1jCEPwpEBF8xO4/CSuWLAc7Rw/Fi8hTxZLKEWnzfJv3gnLhJEN5JVZAM+xCGUmR6f09flNyPFFIpiZmmg5eK562Z8w6SyqHAcJcVLvWBgPDq/dse8GTyRRF4UUWcEwcDEU54Iz9yuQ+1cMKOrzbwPoGA8kXZngixjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xl9hZAdEE08+4rauivz6ATrRNsmeDxBLOhtjcyjskmE=;
 b=byWEBPRLdHMjXWi54XABrL5kI9UNvSAQX30AtBOphYsJbohg0I8Cim8zCQIjPGHdXpVqFYri4vt5PYNbXFncR2Ek9i53BZitAqE+TOG7xOE/N9NYPSNIPVYuZcBsp8ZLqmyn0UmFEDby4DxgvXiC4luEfLRSJKMKFov//J9DEHI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW6PR12MB8705.namprd12.prod.outlook.com (2603:10b6:303:24c::18)
 by DS7PR12MB6069.namprd12.prod.outlook.com (2603:10b6:8:9f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:40:17 +0000
Received: from MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321]) by MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321%7]) with mapi id 15.21.0688.010; Tue, 8 Dec 2026
 21:40:17 +0000
Message-ID: <85fe6297-c873-4609-8f5c-b0dfbce0ffbf@amd.com>
Date: Tue, 8 Dec 2026 15:40:15 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Drop unneeded semicolons
To: Li Peng <pengli01@cestc.cn>, "austin.zheng" <austin.zheng@amd.com>,
 "jun.lei" <jun.lei@amd.com>, "harry.wentland" <harry.wentland@amd.com>,
 "sunpeng.li" <sunpeng.li@amd.com>,
 "alexander.deucher" <alexander.deucher@amd.com>,
 "christian.koenig" <christian.koenig@amd.com>, airlied <airlied@gmail.com>,
 simona <simona@ffwll.ch>
Cc: siqueira <siqueira@igalia.com>, amd-gfx <amd-gfx@lists.freedesktop.org>,
 dri-devel <dri-devel@lists.freedesktop.org>
References: <202612081458123176402@cestc.cn>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
In-Reply-To: <202612081458123176402@cestc.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0388.namprd04.prod.outlook.com
 (2603:10b6:303:81::33) To MW6PR12MB8705.namprd12.prod.outlook.com
 (2603:10b6:303:24c::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW6PR12MB8705:EE_|DS7PR12MB6069:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b0d0dce-8bb5-4259-51cb-08df5573d959
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022115727099003|261021123027099003|261009223027099003|261021121427099003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: mwdIxR5KZzuK+iorcCrwbe8np6swG2/HyM59yBQJhH9DMmY3IcjEUjR91qithVI2JcLYoikuHJg9ekl3OSctzqw9IKnoWrzl4IbLeupA6JeaF/gLf0s7Io3ebMUPASoF7cavlPDgb9I0mO3OfQJdxI4rWyB/ON5ShxuQwq3vS2LJhldyT6QJ9bfah0sj0aa4SQr9vqLXvC8BhEMrAIpRPa6htgvZ0VnFrex1UrSHyMtHnZ5j9tkm4wGFU8MqKBW0InhPrqjmvUZPFirP6tmXfyXawt6ADtBcNmae54J+tFR5FGLVXNwQ4KcW5LF/7qXUL6qIE2eTZC7PErmAJMB4fPJGCB+BID7ey3/2zrTSrRGMUfWtEP9THg5E2JmsHl2dTMLItU6KeOJjoPPMjLUKscvXEfH+FFG/YNOMD3tayPn0dpt5MywEUj5rgMmjtZx1lXywSPC7bMOqjHHH6g0MjezT4/W/OUIpgC2hpvZ08POK0yn6Bk8GT4kdxckaKClZKSMQp5gZuoWvk7n1e6w1PZJ6ukpTZ53QAU6MFuSgeAXN8qewJsTWd0QScLe+TdPC5Rb+2Ba6+X8Nb4gzJPNHw/EDQfinPuBJo43yKgYXBTNxtHnsMeD+dS+mk6u2EHmV3YsgEUTW20xKJJ8fubvyTWjMu+x0pA33QYBL8atUYyk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB8705.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022115727099003)(261021123027099003)(261009223027099003)(261021121427099003)(5023799004)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SW5xTVhzZEYvS1BoMmZHN1hzUFNMY0tqemVwdisyU3dxOWdpQzBRUUFGYUla?=
 =?utf-8?B?VGF6NGJ6UXFpelM3U00yTnZmb3hQMUpLdTk1WmpIMmp6VElHMHMzdnNJQlNw?=
 =?utf-8?B?eGxxTVhnTFg5b2R1N09RbUdqKytXNlQvcFpQamYrN2NMaWUxeXhuamViYmw4?=
 =?utf-8?B?ZnhHOGZtbnNvNTJoK3JlbkVHRWplQ1hOemQxczRWR1ZiaGtDR3ZMZmtFOVZX?=
 =?utf-8?B?dlFiaXNKbXhyL0R6Um9zb01MeTQxcklhVUM5eEFWQmN1VGc4ZnJhYUtPajlH?=
 =?utf-8?B?K3JaODA1Tk5CT0lIZjFrMjA0RkpQR2MzWGVlb0xaa3hOak5tZ213NnlkZFdC?=
 =?utf-8?B?NWsraWE3eHFXbjdYS3JyK0FHSVc3SExNNkt1SDJvN0MxV0VsckRYK3NxeXFT?=
 =?utf-8?B?VXhneG1tZXN1TlJYQ0didjhheXhqVnVOVkg1OFdldHR2WXVma1JSQ3BNU3BX?=
 =?utf-8?B?RDA3MlkwMVAvV1BYZHRhL2YvbFY4V2VOejFhcGlSQWlRZVVHOGhwNkVoOEFr?=
 =?utf-8?B?blZZTlo4eFVvekx5N3Iwc1JQaENZUjdpSmdsNG5QUGw4aWloUm9FcjhDd3hJ?=
 =?utf-8?B?OGlqc2orajREYXNRaWhnbnBBMUJSb2xZcmJDMGczT0VZZEFKOHJzZnBHR2NH?=
 =?utf-8?B?bThJaEp3ekI3ejVuS3pZNlJCaHh3allFMWx5ejNwUXBIMjd3YU5jWU9ZVldl?=
 =?utf-8?B?NklycWVUVTBxSlFKa013dC9oNjBzc0t1WFljQTRvc0YxWkhieEI5cUd2UDM0?=
 =?utf-8?B?S3BZMmVrSHk3ZGNBU2MyWlFYSkwrOTBmQmo1VXpLK2p6RGhKTWNBUjYwL2NN?=
 =?utf-8?B?S0xhN2hOeXd1WUJRNVVjM3NBblltb1VKdWZ2c1VGRzBGZ3ZMSS9ZNlZVa0JV?=
 =?utf-8?B?WVdiaWF0NDZLOVBsTG5ENFhEUFdsSnRnL2RhaXBvdVd0ZW1DeUZ5R0haWm9m?=
 =?utf-8?B?S0Z4TUtKVkI1WW9ONmI2akQ0OGtlWFhHaVBrc3l5aW44RFVKWGJzWGNscWFi?=
 =?utf-8?B?RklhK0ttZ1hFRU53TTBJR0VVVnlQS2lvS05meWdMMzNxU2xSMnF4R1Y1MFlw?=
 =?utf-8?B?YzVOSjFjc2hDVGp6VTRKSkR3YnRycFhHZys4K2Z6WE01TmlWK3hNS2NDQ1BY?=
 =?utf-8?B?WEcvUkFnQ1A5THNXZkw0eDNWTDc3M0tuMUFuTlNIamtDdWNncWVQanh5akdp?=
 =?utf-8?B?a293S3V1L2pocVJrbjA4eFNQazhoOC83aVlkYlVSZTFxcEFwbmEzMTd4YTBN?=
 =?utf-8?B?VkZNaCtCbzVwb2V6TjUxb1gyYlRWdThsR3l0UkxkY2tBQmFLTHp5SWNabGRP?=
 =?utf-8?B?a1NBRVVIcnRxYzhXbGlNbWxyL3VlMUdxNkNSMVpvdFJmK0JIYzVnMXMrc3pq?=
 =?utf-8?B?RzdzMWpIOE91NldhdDdBeExXR3JPY1lZWXR2ZFRjeVpQSnNKQzdyVzFyVWtU?=
 =?utf-8?B?RldxTHlOTE92RDRZSUl6UEtWQ3pPOTF3OWZBbkNZTUczTDVVK2hKalRhY1F6?=
 =?utf-8?B?NHdldFhUanNCWVk5aHVCSG5tNkFERXR6ai8xd2NkNnNUWGFrQnE5Q2dlVlVn?=
 =?utf-8?B?SkFGME1Sd1lWamxIbCt5S1dNeUVMMGIyQjRSclB2RGFyMkZFTGdhQW5nK2ZO?=
 =?utf-8?B?ODU0N1NJeFk5bmVEYzVrZk9WOGNFU2pqc1F5UnNUblJqREFyaFhXVHpTaFd0?=
 =?utf-8?B?S3AvUThhQXNJT21lT2VPV3ZaYU9SeFFWazJBd3oyVEZud29nMlVPUlJTdW5S?=
 =?utf-8?B?ZGdPbHFxbmwxcmp3Tjd3VGhiZEJzZTJuOElpWk04QVVZeUNEVXN5c2JjRUJB?=
 =?utf-8?B?TFFSR2I3elFqZkFRbGNvbFU2VjRiamYxeTBHc1E2MUdQQ0pjVW1DajBpZ3BY?=
 =?utf-8?B?Q3c1WVlUWjVRTkc0WFFSUDlJTnVpaEtHeFpQRmxkZzVNcWVGUUxRYnZDbVFt?=
 =?utf-8?B?M3VhQ0NBS2wzRFl1MlllUWlwNi9tM1VIY0JLMWIweWVTSzNzSlJ0RGdjcW5X?=
 =?utf-8?B?QTFDQnViQzhzbVcyRU8rdGYwSmVtdXp2MjJ5TmFRNFJ2R1VCKzd3NGVSNkJh?=
 =?utf-8?B?c1A2cDMwaTJqUUFDOFRhenFIUU9tWXJLMWlmaTF3dVJMUHlGUHBkcWozeEVM?=
 =?utf-8?B?cE41UmJzUkhzZXdEbWRLQ2Z4ZnRlMzF0V2RjaERwRUFiYmlMMTl2Y2Y0RTdC?=
 =?utf-8?B?ZnoxMVk4S240N2tPa2JoWHpxOXdzMnNPSFdwWGNpSUZWWm5HVWFtblVuL3g2?=
 =?utf-8?B?NFlQZEVEOHcrQzQ4S3VRc3lUL1BHeW1xSDlzcGJxYTI4WVlJMFpRSmlOb2dG?=
 =?utf-8?Q?5xzoV5gxeSoZ5mMAYs?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b0d0dce-8bb5-4259-51cb-08df5573d959
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB8705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:40:16.9516 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: biOWZBvsGw+WAWO6cDXKUTDieBaethZhbJCTnX5i65GhwpbeZE4VsEKOXITrZtCHxeewIlNBFcrD5uS3eHp9nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6069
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

Hi Li,

Thanks for the patch. Unfortunately it does not apply for two reasons:

1. The patch is whitespace-damaged. It was sent base64-encoded and all
    tabs were converted to spaces, so none of the hunks match the
    source. Please send patches with git send-email (see
    Documentation/process/email-clients.rst).

2. The dml2_core_dcn6_funcs_mode_support.c changes are already in
    amd-staging-drm-next via commit 86a6826c595f ("drm/amd/display:
    remove extra trailing semicolon from a couple of statements").

Only the dmub_dcn60.c change is still needed. Could you please rebase
on the latest amd-staging-drm-next, drop the dml2 hunks, and resend a
v2 with just the dmub_dcn60.c fix?

Thanks,
Alex

On 12/8/26 00:58, Li Peng wrote:
> [Some people who received this message don't often get email from pengli01@cestc.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Drop unneeded semicolons.
> 
> Signed-off-by: Li Peng <pengli01@cestc.cn>
> ---
>   .../dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c   | 4 ++--
>   drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c             | 2 +-
>   2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
> index 71d14fb8c830..5dd22003f165 100644
> --- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
> +++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
> @@ -328,7 +328,7 @@ void dcn6_ms_calculate_writeback_bandwidth(
>                  }
>          }
> 
> -       DML_LOG_DEBUG_2D_ARRAY_DOUBLE(outputs->WriteBandwidth, display_cfg->num_planes, DML2_MAX_WRITEBACK);;
> +       DML_LOG_DEBUG_2D_ARRAY_DOUBLE(outputs->WriteBandwidth, display_cfg->num_planes, DML2_MAX_WRITEBACK);
>          DML_LOG_FUNC_EXIT();
>   }
> 
> @@ -4255,7 +4255,7 @@ enum dml2_status dml2_core_dcn6_funcs_validate_solution(struct dml2_core_instanc
>          enum dml2_status status = DML2_STATUS_OK;
>          struct dml2_core_calculate_ms_context *calc_ms_ctx = &core->scratch.mode_support_locals.calc_ms_ctx;
>          struct dml2_calculate_mcache_allocation_in_out *calc_mcache_allocation_params =
> -                       &core->scratch.mode_support_locals.calc_mcache_allocation_params;;
> +                       &core->scratch.mode_support_locals.calc_mcache_allocation_params;
>          struct dml2_core_internal_display_mode_lib *mode_lib = &core->clean_me_up.mode_lib;
>          unsigned int i;
> 
> diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
> index 8c3cc51c07a3..be666bd651d8 100644
> --- a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
> +++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
> @@ -101,7 +101,7 @@ void dmub_dcn60_reset(struct dmub_srv *dmub)
>          const uint32_t timeout_us = 1 * 1000 * 1000; //1s
>          const uint32_t poll_delay_us = 1; //1us
>          uint32_t i = 0;
> -       uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;;
> +       uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;
> 
>          REG_GET(DMCUB_CNTL,
>                          DMCUB_ENABLE, &enabled);
> --
> 2.53.0

