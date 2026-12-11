Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699A3606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 21:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qEmqDFlH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0879110EA63;
	Fri, 11 Dec 2026 21:17:21 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012038.outbound.protection.outlook.com [40.107.209.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07EEE10EA63
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 21:17:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uN19C+UAB22wHqWYr563ePdzXQce2YVMIwiGCjRmZpgCJRgxmAIQi8NfAj0fMjx9nvExoi4CXK0v9JYYexG4P5ioZ5LcOOZTIj12I++ccov/KKMyQ33LTsc6hdHdtuV1LdbssgLeHHQ1vLKfXjFIpB5b5zwABTNxw9jIsTRDEZjdrWN2M6r9r/HC5cn2jvCK3z/EruM0tQYhV+ArehVBlUhNCkRMqfkdrcZkJKQ5FrhjAkDIjQoZFAHzUDroqFrpYUzYQOi+KdQCxDCuGd+VwngjltYILPVyO7nV3UKuW7w/pzrIe1C/ImFwrdvX9QyKQ2d71DwIoCcW49TGs3eeoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dAUqRKZ/O6CqhrAb16wjttPZwoQtMAc9v4iLEdjiPj4=;
 b=o5nYzFMbGXjqqOUvbx4iR5rqZduAJozuPBnh4Dsgl7ChL3F9WtRZSoOm+4tEgQtZrLb74Z80nA7l7kXZtB+j7zu/BDXxffMnY1U6OKJu6cFXSJvT51QhM1hRwGxeumaKt2xU8+dWhUENJ8VdyovyOyNMjZL7MEdryWumDa3TwXWxhscnCDux9EWB6YBfhVozTdaHntRUEOacNEoJ8TMpra81EKHfEOsq5KFtixHlI3jnZB41eVWoCTkQRBuN5MJ3v4GqUNOLvn1ecemcYEimq2deviuLD8Lp+3w9vgPU0dvVGHfIgsZBzKmi9awf5A2+Zkn+X6/EQJzRjlz4OXxczw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dAUqRKZ/O6CqhrAb16wjttPZwoQtMAc9v4iLEdjiPj4=;
 b=qEmqDFlHpE6Vf7orhe5nLv+tJaSNtPblW9zN8VN+O8or+UeXV+bxrzCIy8Dk7A1F4iYytm9FccqsBLzLj1Boyi2mTP8O+mfdWsGhT5pTIka8W1qd941R2LMVlfgyf8piKHcRi2Ffayj/FRIBLbsCX+5yQNMHIQouditl9HeKshg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW6PR12MB8705.namprd12.prod.outlook.com (2603:10b6:303:24c::18)
 by SJ2PR12MB9139.namprd12.prod.outlook.com (2603:10b6:a03:564::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:17:08 +0000
Received: from MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321]) by MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321%7]) with mapi id 15.21.0688.010; Fri, 11 Dec 2026
 21:17:07 +0000
Message-ID: <bf9908c8-9f91-4918-b768-4cf965d834ca@amd.com>
Date: Fri, 11 Dec 2026 15:17:05 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/52] DC Patches December 7, 2026
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>,
 Fangzhi Zuo <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>,
 Ray Wu <Ray.Wu@amd.com>, James Lin <PingLei.Lin@amd.com>,
 Chenyu Chen <Chen-Yu.Chen@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0053.namprd04.prod.outlook.com
 (2603:10b6:303:6a::28) To MW6PR12MB8705.namprd12.prod.outlook.com
 (2603:10b6:303:24c::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW6PR12MB8705:EE_|SJ2PR12MB9139:EE_
X-MS-Office365-Filtering-Correlation-Id: a9a3eca9-7544-4859-ffb9-08df57cc1c65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: j+RPkO3VHW+8nEpO8bHWJXlV3qnpUmpaHyDNEBtNJnMlVeSLGCtapsPNqil0M9kjduI7yv1cQn7TSVx0xUfvyXwe6ewHmSCypFeI8gLP8zdusK0wjA+bfWdCSKPP4yd6yZQp113MR8+d/6t1cx1FJSTitkjeY+/EEL35iseSs/Gy3HVqUkYl6oEODZNDuSEGTsjJ2jqt9d3OmXZw5WfHtezJh+Qxl5fQnb2qOrAiTeLTh2STV8ahRDuvq2/r+jF2XAqGpfIsOKgp+dKnZgVFgho4e+nZH8BdKOQ0W0p/W1OUyeI25UNJ8mOvGep9njc59x8nqRaiCfxiiX35FHA95KcuLPgVKF4FCKrSmvTlS0b/9smIELJbHSJGr8lqi/W1VfLMPVJGbDjlbWp9qWRXOAJfRBPBHCHQn6WSVV2Vud7zJcFbZe3NNmUaLqEm/LRtBHllBPBPIaYLARLCP/rS0cuMzj1jJC2BoMth6jlM6lT03KzmTwezlV1jW6qo0FGawdZs7M99EPSVh3fhUnAxyxanBWTMuKKA4kc2+6EzHIVRQODR3+NP93rfsnD7QVaMjoEA/tixGXjKd39CmljKI8JnNgcra2DqbrCEa31LD9nhx/PAIu7QQKxtI86DL6Ku9FH8s6gPCzocwG5ijnkSSq06A/cP6TYlvDoLKKxrYLg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB8705.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dUNPYmdJMHIwcW00OWtDQVBIOVFrN2JQQkt1STN0NzVBdFJPSWt0K1ZUUGc1?=
 =?utf-8?B?NWxwNGhxYi9BVHBFQUU3aEdia3hoQmhOaTBHMmNBNjdoUHNHcmVPeDhEVHRW?=
 =?utf-8?B?YktPbHN6Q0QxSFFDV2NHNGszdjlVUGxvYmlmUFBIb2JMQzY2R3ZtYXJUSXZ0?=
 =?utf-8?B?WGM0TU1ZeVhVSndwRng1QWZLdDhsQ2NMY25GYVphOFJBSm1DeXA3V0QzODhp?=
 =?utf-8?B?RHA3c1VZaDVSVW5nbUN5NzhJUk1Ub0VQaVR4OHhmWk1sendhb29vYVhuVUZF?=
 =?utf-8?B?MEtJSnVqZ0pFSVJJWUo0RGcrdTBkSXRub0RtbU1YM1N2bW9sVUg3Ry9YSTM5?=
 =?utf-8?B?NVZINlpwL1Z0NWdXaFFUWWpwcTlDT2FDcmRWRFdzUnJqT3hucXNEQXdvbzA4?=
 =?utf-8?B?WDk2anZmbm5ISWZJbFAxNlhkNEg2SW1jbE9rd2Y1d2E5SWphMWN5cUhxZEg0?=
 =?utf-8?B?bUcrSksvOXlLQ2xUcGJ1UWtmSGVzYlFuZVhabnhaV0l3ZitlRzZoOTFOUEZj?=
 =?utf-8?B?UEhvaHJQaUZPOUpXSHZnRnRFRm9TbERMYmdlTnhsV29vZllKQlo1c1RLL1gv?=
 =?utf-8?B?MHN0TlJ0SVF4NGxlVFFCaGhoQmU1a1VhQ2doTDh0WG1wUGM5Q2hpZ0dGS3dC?=
 =?utf-8?B?c0RMVlE0eCtrdlhsL245TmVSclNqYnUwYzZjS0MybTNiTmVXZldHWnU3bE9r?=
 =?utf-8?B?QzdTT25jWVhkMmx5TXlKa3ZKaXBaczhOWWVSQ0dUTVR1TWQ5NUljS0pHVDBT?=
 =?utf-8?B?eVdCaXpWS0tOdFZINWthQ1JjVUNnQy80QlRDRno4bG5oYU1yTUw2MzliMk1I?=
 =?utf-8?B?ODJrTFZGakd3eXF4SjRQektrSE9qWHJhOVJUcTkwWDJyc2hBZXF0dEpQZkRK?=
 =?utf-8?B?MllHdmdMbjRVWWx3ZGFVKzF1ZmlZTng1TkowZzVRczBtdXF6aE5lWEEwVVVy?=
 =?utf-8?B?Vi93UjdLOUExZDU2QVkrbU9IbnlzN3BkU2xMbmVnM3lRQTVnZ283T1RVL0xL?=
 =?utf-8?B?NTIvQVNBQzlpR2NuNDlBSTBRU1Y3eVpCZVhGalM0Ukpla0hZcXlDazhDY3BN?=
 =?utf-8?B?VS9VVVhLVktPY1NCZkJvU2ZQb2VxRjZBb29WUFFGMS95TkRPZXRrSzFWZnc2?=
 =?utf-8?B?bUlIN2Naa2lBSEpzQld6b2tjd0dlOWhpejZPY0l5aE8rZVFxL3ZEZ0t2MDdP?=
 =?utf-8?B?dnVQcDV3QitwRDVhVUZwQlZlNXRhOTgxb2N4WFhFeUprZTZqbGFwZHZTT1d5?=
 =?utf-8?B?ZlZZUnM0V3BNL1BTU25QYW9KN3poR2oxZG4vTzNlYnIySWtYamVSd25qN012?=
 =?utf-8?B?ZWg2VVZZNStzeWxpcnNMUDJzaXdYdzUvM2FZVVFBQzdod2oyQmZETWxmazhy?=
 =?utf-8?B?cmhPL2N4NTZsY1RrZlE2QmcwUFBwWDdiamswVldlbHBjM25La3plcmU4OWtM?=
 =?utf-8?B?MkZUUWVoY1BoWk1paENGZnpUR2d4T3ZqVkdwZ093cG5TTnpTQ1VuVXl0YmFE?=
 =?utf-8?B?eVFxa2RzekpZM2RsbEVTVDRIVm5wM215KzN0em1ISG1JeUVnYlJudjF2UjVF?=
 =?utf-8?B?MWVtcm9MWkpzTUpHQU92NDMzQkpINFRPdGUwWWJhQko3ekpQYURHL1VhMjNt?=
 =?utf-8?B?aSs3cmpFaU0zRTB5WTMzejFzUFBJZklpOHRza2hHTFp4citFL2l1WUhmVU5Y?=
 =?utf-8?B?VCt6YW13R04vaGZTMUpaWUZOUUdiUUNQaTNOZ2o3eGw1Q2xyTU9NK29YYU1r?=
 =?utf-8?B?UTVQNThwMTVsTmJiYkFQZGlpM0F4R20wamhhbUlWcEZnWW1WUk1IZDB3cjhm?=
 =?utf-8?B?djBVbERRaEMycWVBbzlLTlZZNFhLL0owSkFkSjhXUmFSOXZjYVF5R1FFQ2xK?=
 =?utf-8?B?YXZJbmJvMDd6bzRRY2VxL29KTi9Eb05ydWpyQ0dXUUs0ckhGbjNiSm5NcFdi?=
 =?utf-8?B?eThhcDRCM1BRdlBueHkvVG1QZ0VtZ01jOEJJQnZQSjIxZDdPVjJSSEJHb1Mz?=
 =?utf-8?B?WTdHd2NLa3I2bm5HOG1RZ2dQTEJGK09BWXQ0SmhGRGNDaE5aaW8xUEtkRUVO?=
 =?utf-8?B?UDFTK0pyeDFrV0ZwU3BzN2tJQkxkSndiNEVNVWtVb0hiaTlObTAzL1NmbGlM?=
 =?utf-8?B?SjdqME5KUXBCSURPNk45U1RROUFnMHdEMEpGK0xPTEtQOVkxVlRKUmVxRXFh?=
 =?utf-8?B?TFZwcUMyeHFoZkRBZW1iNC9ZMTV4V1dwTmRvWDdyMkFQYndudGRSMUhYbG44?=
 =?utf-8?B?QThTZmQ4VERPNWhrUW4rNE1STFJMckNqNWN0aVVhR2E4M25BSGw5cTViemY5?=
 =?utf-8?Q?0RA0sOEXNyqKNNpqDp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9a3eca9-7544-4859-ffb9-08df57cc1c65
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB8705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:17:07.4077 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ysCo/fSrUjn2sevgLwlFUalwqZdnNprCfnjVBupQHaBk2AwK0CtDNdFM/SNCFbYWZu18J1W92YSU16FpjnK+Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9139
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Alex Hung <alex.hung@amd.com>

On 12/9/26 13:03, ivan.lipski@amd.com wrote:
> From: Ivan Lipski <ivan.lipski@amd.com>
> 
> This DC patchset brings improvements in multiple areas. In summary, we highlight:
> 
> - DCN6: Add Alternate + DRR p-state strategies and force disable DPP
>    cursor on plane reset
> - DC2: Program ODM 4:1 and ODM 2:1 with MPO
> - Harden debugfs: validate link rate set index in edp_ilr_write, use
>    scnprintf() in dcc_en_bits_read(), test bounds before dereferencing
>    in the parser, terminate the write buffer, bound the DMCUB
>    tracebuffer by its window and use simple_read_from_buffer() in read
>    handlers
> - Fix trigger_hpd_mst_set() to skip writeback connectors and end the
>    connector list iteration; skip writeback connectors in
>    update_phy_id_mapping()
> - Fix MST DSC: count free time slots like DRM in increase_dsc_bpp(),
>    test DSC fair share on 128b/132b links, offset fairness vars by
>    link, compute FRL MST DSC bandwidth in 64 bits, give unallocated
>    payloads no old time slots and report failed DSC enable DPCD writes
> - Apple XDR display fix
> - Skip the EDID test response when no EDID was read
> - Clamp brightness to max in convert_brightness_to_user()
> - Probes: support windowed average bandwidth probes, disallow P-state
>    during measurement and require a stream scope for one-shot probes
> - Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE and remove the
>    PREPARE_BANDWIDTH block sequence opcode
> - Correct pg_status check
> - Do not read unused HPO stream encoders in hw state log
> - Add is_odm_enabled callback to skip init_odm on active ODM pipes
> - Pause memory latency counters in cstate
> - Block CAB notifications per ASIC
> - Fix arithmetic and range checks: keep freesync vtotal difference
>    signed, take bandwidth as u32 in kbps_to_peak_pbn, divide by the
>    full divisor in add_fs_modes, bound the clock before HDMI colour
>    depth search, clamp out-of-order timings, compute centring offset
>    signed, keep HDMI VRR max refresh within u16, compute refresh rate,
>    plane scale and max refresh (uHz) in 64 bits and saturate the fixed
>    refresh rate to u32
> - Reject 10-bit and out-of-range i2c addresses
> - Add KUnit tests for the connector range checks
> - Update cable ID precedence to match spec
> - Make the Adaptive-Sync SDP line ASIC specific
> - Add set_low_power_state for DCN315 clk_mgr
> - Promote DMUB firmware to 0.1.88.0
> 
> Cc: Dan Wheeler <daniel.wheeler@amd.com>
> 
> Alvin Lee (1):
>    drm/amd/display: Add Alternate + DRR p-state strategies for DCN6
> 
> Ashwin Santhosh (1):
>    drm/amd/display: Make the Adaptive-Sync SDP line ASIC specific
> 
> Charlene Liu (1):
>    drm/amd/display: Correct pg_status check
> 
> ChunTao (Chun-Tao) Tso (1):
>    drm/amd/display: Set Replay frame skip enable DPCD per support
> 
> Deshui Guo (1):
>    drm/amd/display: Add set_low_power_state for DCN315 clk_mgr
> 
> Dillon Varone (1):
>    drm/amd/display: Block CAB notifications per ASIC
> 
> Eric Bernstein (1):
>    drm/amd/display: Do not read unused HPO stream encoders in hw state
>      log
> 
> Fangzhi Zuo (2):
>    drm/amd/display: Manage Apple secondary DP links
>    drm/amd/display: Disable FEC for 6K tiled displays
> 
> Ivan Lipski (1):
>    drm/amd/display: Force disable DCN6 DPP cursor on plane reset
> 
> Michael Strauss (1):
>    drm/amd/display: Update cable ID precedence to match spec
> 
> Rafal Ostrowski (2):
>    drm/amd/display: Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE
>    drm/amd/display: Remove PREPARE_BANDWIDTH block sequence opcode
> 
> Taimur Hassan (2):
>    drm/amd/display: [FW Promotion] Release 0.1.88.0
>    drm/amd/display: Promote DC to 3.2.411
> 
> Tom Chung (30):
>    drm/amd/display: Validate link rate set index in edp_ilr_write
>    drm/amd/display: Use scnprintf() in dcc_en_bits_read()
>    drm/amd/display: skip writeback connectors in trigger_hpd_mst_set()
>    drm/amd/display: Test the bound before dereferencing in debugfs parser
>    drm/amd/display: Terminate the debugfs write buffer
>    drm/amd/display: End the connector list iteration in
>      trigger_hpd_mst_set()
>    drm/amd/display: Count free MST time slots like DRM in
>      increase_dsc_bpp()
>    drm/amd/display: Test DSC fair share on 128b/132b MST links
>    drm/amd/display: Offset the DSC fairness vars by link in the MST loops
>    drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
>    drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
>    drm/amd/display: Give an unallocated MST payload no old time slots
>    drm/amd/display: Do not report a failed DSC enable DPCD write as
>      success
>    drm/amd/display: Skip the EDID test response when no EDID was read
>    drm/amd/display: Skip writeback connectors in update_phy_id_mapping()
>    drm/amd/display: Clamp brightness to max in
>      convert_brightness_to_user()
>    drm/amd/display: Keep the freesync mode vtotal difference signed
>    drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
>    drm/amd/display: Divide by the full divisor in add_fs_modes
>    drm/amd/display: Bound the clock before the HDMI colour depth search
>    drm/amd/display: Clamp out-of-order timings when filling the stream
>    drm/amd/display: Compute the centring offset in signed arithmetic
>    drm/amd/display: Keep the HDMI VRR max refresh within the u16 range
>    drm/amd/display: Reject 10-bit and out-of-range i2c addresses
>    drm/amd/display: Compute the refresh rate in 64 bits in
>      set_master_stream
>    drm/amd/display: Compute the plane scale in 64 bits
>    drm/amd/display: Use simple_read_from_buffer() in debugfs read
>      handlers
>    drm/amd/display: Saturate the fixed refresh rate to u32
>    drm/amd/display: Compute the max refresh in uHz in 64 bits
>    drm/amd/display: Add KUnit tests for the connector range checks
> 
> Tony Cheng (2):
>    drm/amd/display: Program ODM 4:1 in DC2
>    drm/amd/display: Program ODM 2:1 with MPO in DC2
> 
> Wenjing Liu (4):
>    drm/amd/display: Support windowed average bandwidth probes
>    drm/amd/display: Pause memory latency counters in cstate
>    drm/amd/display: Disallow P-state during probe measurement
>    drm/amd/display: Require a stream scope for one-shot probes
> 
> Yi-Ling Chen (1):
>    drm/amd/display: Add is _odm_enabled callback to skip init_odm on
>      active ODM pipes
> 
>   .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  10 +-
>   .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   1 +
>   .../display/amdgpu_dm/amdgpu_dm_backlight.c   |   2 +
>   .../display/amdgpu_dm/amdgpu_dm_connector.c   | 129 ++++--
>   .../display/amdgpu_dm/amdgpu_dm_connector.h   |   1 +
>   .../drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c |   3 +
>   .../amd/display/amdgpu_dm/amdgpu_dm_cursor.c  |   7 +-
>   .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 314 ++++-----------
>   .../display/amdgpu_dm/amdgpu_dm_freesync.c    |   7 +-
>   .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  35 +-
>   .../amd/display/amdgpu_dm/amdgpu_dm_helpers.h |   6 +-
>   .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  64 +--
>   .../tests/amdgpu_dm_backlight_test.c          |  24 +-
>   .../tests/amdgpu_dm_connector_test.c          | 380 ++++++++++++++++++
>   .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  32 ++
>   .../tests/amdgpu_dm_mst_types_test.c          |  60 +++
>   .../amd/display/dc/bls_builder/bls_builder.h  |   2 +-
>   .../dc/bls_builder/dcn401_builder_internal.c  |  36 +-
>   .../dc/bls_builder/dcn401_builder_internal.h  |   6 +-
>   .../bls_builder/dcn401_non_seamless_builder.c |   4 +-
>   .../dc/clk_mgr/dcn315/dcn315_clk_mgr.c        |  26 +-
>   drivers/gpu/drm/amd/display/dc/core/dc.c      |   2 +-
>   .../drm/amd/display/dc/core/dc_hw_sequencer.c |  57 +--
>   .../gpu/drm/amd/display/dc/core/dc_resource.c |  80 ++--
>   drivers/gpu/drm/amd/display/dc/dc.h           |   2 +-
>   drivers/gpu/drm/amd/display/dc/dc_dp_types.h  |   8 +
>   drivers/gpu/drm/amd/display/dc/dc_probe.h     |  15 +-
>   .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |  17 +-
>   .../dml2_core_dcn6_funcs_mode_programming.c   |  22 +-
>   .../dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c |  50 ++-
>   .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c | 107 +++--
>   .../src/inc/dml2_internal_shared_types.h      |  13 +-
>   .../drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c  |   3 +
>   .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |  36 +-
>   .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |   7 +
>   .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |   4 +-
>   .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   | 187 +++++++++
>   .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   5 +
>   .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   6 +-
>   .../amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c |   4 +-
>   .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |  62 ++-
>   .../drm/amd/display/dc/hwss/hw_sequencer.h    |  27 +-
>   .../gpu/drm/amd/display/dc/inc/core_types.h   |   3 +
>   .../dc/link/protocols/link_dp_capability.c    |  36 +-
>   .../link/protocols/link_edp_panel_control.c   |   3 +-
>   .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.c   | 218 ++++++----
>   .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   8 +
>   .../dc/resource/dcn10/dcn10_resource.c        |  27 ++
>   .../dc/resource/dcn10/dcn10_resource.h        |   4 +
>   .../dc/resource/dcn20/dcn20_resource.c        |   1 +
>   .../dc/resource/dcn201/dcn201_resource.c      |   1 +
>   .../dc/resource/dcn21/dcn21_resource.c        |   1 +
>   .../dc/resource/dcn30/dcn30_resource.c        |   1 +
>   .../dc/resource/dcn301/dcn301_resource.c      |   1 +
>   .../dc/resource/dcn302/dcn302_resource.c      |   1 +
>   .../dc/resource/dcn303/dcn303_resource.c      |   1 +
>   .../dc/resource/dcn31/dcn31_resource.c        |   1 +
>   .../dc/resource/dcn314/dcn314_resource.c      |   1 +
>   .../dc/resource/dcn315/dcn315_resource.c      |   1 +
>   .../dc/resource/dcn316/dcn316_resource.c      |   1 +
>   .../dc/resource/dcn32/dcn32_resource.c        |   1 +
>   .../dc/resource/dcn321/dcn321_resource.c      |   1 +
>   .../dc/resource/dcn35/dcn35_resource.c        |   1 +
>   .../dc/resource/dcn351/dcn351_resource.c      |   1 +
>   .../dc/resource/dcn36/dcn36_resource.c        |   1 +
>   .../dc/resource/dcn401/dcn401_resource.c      |   1 +
>   .../dc/resource/dcn42/dcn42_resource.c        |   1 +
>   .../dc/resource/dcn42b/dcn42b_resource.c      |   1 +
>   .../dc/resource/dcn60/dcn60_resource.c        |  15 +-
>   .../dc/resource/dcn60/dcn60_resource.h        |   4 +
>   .../gpu/drm/amd/display/dmub/inc/dmub_cmd.h   |  25 ++
>   71 files changed, 1627 insertions(+), 598 deletions(-)
> 

