Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45A3606A689
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AyMjqQiP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7267910E746;
	Fri, 18 Dec 2026 15:47:25 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010040.outbound.protection.outlook.com [52.101.201.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54DD411384A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:47:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KoLj0JNUtDTLpOSsfdihtjIlGHWwqyNLBSSB2eMyVPdrTilEOwID7wMXBvzCraZsyAmvM7XK6tGGa+D+zOfAiIdYX9rUwtWpqKZ2xQuKuyH4m8W5t4mIwHFYMjnMTnb1gspee93OaxGclszFdh4htC9NQ+QzB7+6ILzKBNrCcGYbnVlOUgbLZyzikURChZEyaQQlcEzSfvhgoD0zj5xxbHv7KBzxRWIG1BQvwrim5yJY/2ipK4J4XkcD3c1MoQ4ME8wRX32LfCXrO6MmnXrNW9lo3QMVRvCxDm9Ei694ROI0LzG1xm0FDald4HgTGsIZTJ0EjBdJF0+9g8yrn8BGEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K7zn3MV6AInzqOw4icjpDDrc0ijgUP+PftFuKNkFJYU=;
 b=HM7MHNt02FfqAIArLmuwjSA1cOJVWhRZd30nslkjczbS6b5NCUHMIXFjAM1zdc8gRBrzG3RHASC5+My4iyJa9qh2oCaiJ7O1OoVEZs+k06CbwKUbPhakDA5kjR+709osZakyjObfQnFYIAFKt9gP1NNCDaF0tT1cucJIHfKfvMEHNt8yHnYJ/UOROaSNK+lZqmx3HxtYJQgirgePOdkXmsZeD6UJZ3bZ9nmy0Fzmju+TMUH1/82IfNf6EvUJfJDJAqCev65K9ZaHfTbNXpifJfK2UxWsVmxbkx7LYPA6vN/X+932vVourhFnZQnYNIdF0b8XoP7KvMJj518BlXWqOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K7zn3MV6AInzqOw4icjpDDrc0ijgUP+PftFuKNkFJYU=;
 b=AyMjqQiPF+kJakQFvsPxpKhxfuB7Uob/CSOKElE6H0Bow01NurfQu7jL2KadIGjv9XmUJGlhqUxI9CAqwtOZJlLSdxi3jvcF7ysj4xedJh/Q3RFgvCDI8FCh+C0uLfwmwGmYie7gbmUW0R9MCLSfpqZ6b2jcjNmbuRct56OPa4M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW6PR12MB8705.namprd12.prod.outlook.com (2603:10b6:303:24c::18)
 by AT6PR12MB717548.namprd12.prod.outlook.com (2603:10b6:170:10f::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 15:47:16 +0000
Received: from MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321]) by MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321%7]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 15:47:16 +0000
Message-ID: <36ae1fe1-ff27-4ee4-a24a-a0db2f2b3927@amd.com>
Date: Fri, 18 Dec 2026 09:47:04 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/29] DC Patches December 14, 2026
To: Dmitry Artemenko <dmitry.artemenko@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>,
 Fangzhi Zuo <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>,
 Ray Wu <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 James Lin <PingLei.Lin@amd.com>, Chenyu Chen <Chen-Yu.Chen@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: QR0P297CA0017.MEXP297.PROD.OUTLOOK.COM
 (2603:10b6:3d0:16::13) To MW6PR12MB8705.namprd12.prod.outlook.com
 (2603:10b6:303:24c::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW6PR12MB8705:EE_|AT6PR12MB717548:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f90ccea-0a59-4ce2-824c-08df5d1e3061
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261102123227099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: skvdCrZNz5lJMmu7R+AdvlnH9WtXORA0jnbgmWSeBUs95wOGECAjGSwmQmdwSsRak4wHJqqRW/MR9H+tPcxtbFWaTpciCzmZiWYWnyX91fWzPGlT+TizlrQguL5jtDVAGh3q8UY/Ih+b0zQIbl+I1261QDY0+rO2KMCthNRZAVFHZzRxyTyi0ErIDTvYL9+rED7Ml1qA93v8b3WOyYbgKXY5yQ8e67+yxWDm+0lbddTOJPMKL6zgZ1ukmP9TruYeXoGqqzalAGVrOYOdmUJlaxRi/kLFVvy3EyXL/12O26G6Pc4r0X73yRzTHXQvnOEWTO7y/NrWdSkcd+NUprowKiToSkX9KkuYVs4g7ZDXwlKtGuKItAlLWu111Cs3yLmCSXunrCdrnsYgwe0cIBFhBIes1wlaGAdSjr8t6RWIy4yVDzPXgSTyLzf6gtwR71MssU4KBgconW+g3uDYNhtvrxGj/6nMsOsxMaEUBOs9+YGYCg17AJdaDPVPRdCjwM502EWiVPj88jIdyd5PQiRa/eplq5qlhVAJPhEKEceqee/xVj8iq5SU6TrD6vwvp/lRk+g+DPD82P5n+offGRHljLfV80qbwKrdUxGX9UDLxbK9oPob9E5fI2Nl87anei5OvuTc6yQzI2XQgPTnuWhTUjhSc1OneM4p9SdenIq0VXM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB8705.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MGJScnNvUmxNbXZkbE44MUd6VEw5cWZZVlA5NXB6MVU4Q2lIdExKc2VXVUsr?=
 =?utf-8?B?bU9kcHBpcjlHVXN2eWZTOThFUUlyakpKYkkvVFd0U1ZjYzJHbDh0aEZUc0RM?=
 =?utf-8?B?ckZFeWhjSzVySkpLWnVOMXdiK2hETTBYMVFUNnZrZmt0OHpxYXkvaldELytz?=
 =?utf-8?B?bDRCV0xWdlE0VUhBR2toTk80OWVmQlZGVjNtK0tJUlVLY3pMbUsyYWRkYkxq?=
 =?utf-8?B?TmppNHJHa0F5cUVuUmtJMU4yU3NPYnFxa0YyVUhWUmhnVkVYYlVQTnowZ2FE?=
 =?utf-8?B?aDZZcFFFUTVPMVRGMFVFME5mSHRaNy9Yb0M0VGhzVmVKaEZ2ZDBCaklxVWZG?=
 =?utf-8?B?a0xIVGtKYTg5YTNmSHc4dHRpbXRqL2JVaWYyMTB4TEc3Z3gxVVBzcjNuT0xq?=
 =?utf-8?B?ZldDbjhRUStzMlRwQlFnZmFEOFBTc0w1Tk9CWTg2QkFXVkpXd3owUm9wTUw0?=
 =?utf-8?B?L1V1d2xmTDBtZzdsL09DcFZuUGZ0VCtQclByZUZGdkYrUXQ3QXY3ejkwTjVP?=
 =?utf-8?B?N3IyeGRjVFVaWWs0ZHVqdEpwbkF1cGx2dDlNUWVqVWhYNkU0TTIxenBRNlI0?=
 =?utf-8?B?aUoyRnRhY3NFQWtIWnBpUXRJV1BJUFlwVldGTllqQUhNRzhVU0xNQ3ZuTXpt?=
 =?utf-8?B?cVZjanJuWW5pUHpxTzNycG9lajNnbzc4WjVYbmgxNlFreldMYmQ3NEd4WXM4?=
 =?utf-8?B?d0QwU2YxOVNTWXo0Rm9nWkhVOG92am5uQ3hlUS9xd3VTcWoxc0tDUWNjMDB6?=
 =?utf-8?B?MDBSejB3aFpVMlBYZUlYdURRa1hXbEgrWlA1TjhycW8rdDZremJLWmJwOG5P?=
 =?utf-8?B?a1FiNjNXTzNZTjFZMW04MVNlb09xTmd6ZU0xVmZtNWtyR0xGYjJsRlhSSmx0?=
 =?utf-8?B?dGxCcDV5OUg2dC9hejBKQ0E5amZNZGs1andGU3pTeTBXS2xCUlZjaUNuYUJt?=
 =?utf-8?B?MTF1QVNvK2JlaVhsM09TT1NyUGJqODhSd3dIZGtEVk15MmMzekE5RGtONEN6?=
 =?utf-8?B?RGl5R1ZBa2JZVzl4VDYvalRMc2Y1MnFXS3VMVzJOVFgvRHczYTZJTGJtdldL?=
 =?utf-8?B?dE4vODdtblpCR0NkVHVXZWNDbjhQdFJ1UDZJakltSitxaHBONU80ZUVkWnVu?=
 =?utf-8?B?WDVHVmdwWDdXYURaU01DeExjVXpUSUtkL1pvUFFDalRuY3pqa0R5Q01Iekoy?=
 =?utf-8?B?aU5UVmU0S0F5bUs5RjVDUXB5UFdsV0wvbHFHdU9pcG1DdnhSUFpHU01uVHdM?=
 =?utf-8?B?WU9ZTCs1L250bUgzOW1GTVBCbW1UcG82YlpGOE1uYzg2RThGaGI5aE1JRDhH?=
 =?utf-8?B?S0hYM3laR3h4elhIa3JOM1E4ZmRXWFN1bjQ1QVdaSTlaWHI2QVJMWGZqdGN6?=
 =?utf-8?B?L1YxR1FxNkhXcDAwOFhaTm5vNjEwckxoNWFUR1dwb3lRdmluNmlqYXpjSjNn?=
 =?utf-8?B?ZC9vcVNrN0Y0OUYwWlVPY1NPbHJyWWFmRGNIZE1WL0xMOWM1eGJRbGRtRTRG?=
 =?utf-8?B?bFpoMkM2b0pIQVJCRHpzbHRIS1ZLa3JsRnlQdDlEdko1RWttRmU5akhzcDRK?=
 =?utf-8?B?YmFPUnU5OHB3QUNla3U4V3ZCNktVejlCREdEN3F2alJBNkV2Wnd2VE1BM1ow?=
 =?utf-8?B?dEErYzV1MVhaY3FQaGJRQ0ovN0VjUi9NVVBvWVdYb0Nibi80blhzN0ZaRSt3?=
 =?utf-8?B?VUovTU92RFV2UkJLTFJXU1hPRWxYM2xhYTNxMDRiQkFHN1VZQ1JEYngvbng0?=
 =?utf-8?B?cGRUU1JPVnV4NHphWHpSRkVRQk9sdm01c2VNV1R6di9XZ2JHdjBMNldvUEcr?=
 =?utf-8?B?QTNEL3pKeWphNU5jSmYxMlMyNnpYNTBpc2d3bFJGTUJRMnVhTExueldWbFJa?=
 =?utf-8?B?U0djV2ZzbUtNMHNMeGNSaFQzNU9JOXN2YWtLcnNzM2pXQ05wcVkvT2RkSGhF?=
 =?utf-8?B?Y25VZ2FkZmFmZGtmbEdMM0s1cURMaUp6TzZwbXhZYVZVS0gwNUFLZUlPc2tW?=
 =?utf-8?B?eHRsUk5VdEdiTTVtTVlxcVBONmM5bG9wamxCVWZlMmI1Q0xDb3czc3dPQUZZ?=
 =?utf-8?B?YWtwQVBUYmY0NnQ3STcwSC9SNTFhdnJOTXBhNnpraXU0R0ZiU1Q2aEYrL1Uw?=
 =?utf-8?B?M21BcUVjZFFNREduYUVONUlzb3ZaUmxZem1RU0FZRGE1Q2dza2J5bGcwenVw?=
 =?utf-8?B?SEwrSGhMRjBoRkdJM0hZN0pSL1hGSTRyZENMK0VqbEVPc1M0RFA1NmVvbmo3?=
 =?utf-8?B?cmZRRWppUnE4ZWQ2VjNsTHRQQWpFOWc2Z3Z3L1RjWUI3K2JJWjFPNCthOCt1?=
 =?utf-8?Q?Q/PzDCCzWGFFOSTIHT?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f90ccea-0a59-4ce2-824c-08df5d1e3061
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB8705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:47:15.5287 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2EtClOTM6XC/KueJcxQzbo3SDdH1dL+Au04sVvJn3xv/AFwJhxfPGXR5zw9rcojw40oi6l9DVrEE4JrL6gWkkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB717548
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is
Reviewed-by: Alex Hung <alex.hung@amd.com>

On 12/15/26 15:08, Dmitry Artemenko wrote:
> This DC patchset brings improvements in multiple areas. In summary, we have:
> 
> * Report alt-channel support in capabilities debugfs and probe latency
>    sample count
> * Only offer the ABM property when ABM can work and use the same check
>    for panel_power_savings
> * Disable temporary DCN60 UTM overrides
> * Update reporting of P-state support for mandatory P-states
> * Fix HPO HDMI DME instance on DCN42
> * Set DPIA callbacks on minimal encoders
> * Split cursor attribute, cursor position and output CSC programming
>    into BLS block steps and add runtime logs for BLS sequences
> * Add Smart Power OLED pause command
> * Remove unused P-state force opcode
> * Set DCFCLK hard min on DCN315 low power entry
> * Fix DCN42B resource count mismatches
> * Move info frame programming out of ASIC HWSS callbacks
> * Fix uninitialized variable in DCN6 watermark calculation
> * Rename DM_ISM_EVENT_BEGIN/END_CURSOR_UPDATE
> * Disable/enable replay across GPU reset and add KUnit tests for the
>    replay reset paths
> * Report whether a cursor update is waiting for VUPDATE and read that
>    status through the hardware sequencer
> * Refactor TG_LOCK HWSS opcode
> * Add SCALING_FILTER plane property
> * Remove unused dcn10_dwb.h
> * Disallow P-state during urgent probes and do not force urgency while
>    P-state is off
> 
> Cc: Dan Wheeler <daniel.wheeler@amd.com>
> 
> Alex Hung (1):
>    drm/amd/display: Remove unused dcn10_dwb.h
> 
> Austin Zheng (1):
>    drm/amd/display: Update Reporting Of P-state Support For Mandatory
>      P-states
> 
> Chenyu Chen (2):
>    drm/amd/display: Only offer the ABM property when ABM can work
>    drm/amd/display: Use the same ABM check for panel_power_savings
> 
> Cruise Hung (1):
>    drm/amd/display: Set DPIA callbacks on minimal encoders
> 
> Deshui Guo (2):
>    drm/amd/display: Add Smart Power OLED pause command
>    drm/amd/display: Set DCFCLK hard min on DCN315 low power entry
> 
> Dillon Varone (1):
>    drm/amd/display: Add runtime logs for BLS sequences
> 
> Gabe Teeger (1):
>    drm/amd/display: Fix DCN42B resource count mismatches
> 
> Gabriel Abarca (1):
>    drm/amd/display: Fix uninitialized variable in DCN6 watermark
>      calculation
> 
> George Zhang (3):
>    drm/amd/display: Rename DM_ISM_EVENT_BEGIN/END_CURSOR_UPDATE
>    drm/amd/display: Disable/enable replay across GPU reset
>    drm/amd/display: Add KUnit tests for the replay reset paths
> 
> Harry Wentland (1):
>    drm/amd/display: Add SCALING_FILTER plane property
> 
> Ivan Lipski (1):
>    drm/amd/display: report alt-channel support in capabilities debugfs
> 
> Ovidiu Bunea (1):
>    drm/amd/display: Fix HPO HDMI DME instance on DCN42
> 
> Piotr Maziarz (3):
>    drm/amd/display: Split cursor attribute programming into BLS block
>      steps
>    drm/amd/display: Split output CSC programming into BLS block steps
>    drm/amd/display: Split cursor position programming into BLS block
>      steps
> 
> Rafal Ostrowski (2):
>    drm/amd/display: Remove unused P-state force opcode
>    drm/amd/display: Refactor TG_LOCK HWSS opcode
> 
> Taimur Hassan (3):
>    drm/amd/display: Report whether a cursor update is waiting for VUPDATE
>    drm/amd/display: Read the cursor update status through the hardware
>      sequencer
>    drm/amd/display: Promote DC to 3.2.412
> 
> Tomasz Siemek (1):
>    drm/amd/display: Move info frame programming out of ASIC HWSS
>      callbacks
> 
> Wenjing Liu (4):
>    drm/amd/display: Report probe latency sample count
>    drm/amd/display: Disable temporary DCN60 UTM overrides
>    drm/amd/display: Disallow P-state during urgent probes
>    drm/amd/display: Do not force urgency while P-state is off
> 
>   .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  32 +-
>   .../display/amdgpu_dm/amdgpu_dm_backlight.c   |  34 +-
>   .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c |   7 +
>   .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |  64 +-
>   .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h |  18 +-
>   .../amd/display/amdgpu_dm/amdgpu_dm_plane.c   |  38 +-
>   .../tests/amdgpu_dm_backlight_test.c          | 448 ++++++++-
>   .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      |  92 +-
>   .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    |  97 ++
>   .../display/amdgpu_dm/tests/amdgpu_dm_test.c  |  81 ++
>   .../dc/bls_builder/dcn401_builder_internal.c  |   2 +-
>   .../display/dc/bls_executor/bls_executor.c    |  48 +-
>   .../dc/clk_mgr/dcn315/dcn315_clk_mgr.c        |   8 +
>   .../display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c  |   4 +-
>   drivers/gpu/drm/amd/display/dc/core/dc.c      |  51 +-
>   .../drm/amd/display/dc/core/dc_hw_sequencer.c | 861 +++++++++++++-----
>   .../gpu/drm/amd/display/dc/core/dc_resource.c |  42 +-
>   .../gpu/drm/amd/display/dc/core/dc_stream.c   |  36 +
>   drivers/gpu/drm/amd/display/dc/dc.h           |   7 +-
>   drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c  |  30 +
>   drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h  |  13 +
>   drivers/gpu/drm/amd/display/dc/dc_probe.h     |   4 +-
>   drivers/gpu/drm/amd/display/dc/dc_stream.h    |  14 +
>   .../gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h  | 267 ------
>   .../dc/dio/dcn20/dcn20_stream_encoder.c       |   2 +-
>   .../dc/dio/dcn30/dcn30_dio_stream_encoder.c   |   2 +-
>   .../dc/dio/dcn30/dcn30_dio_stream_encoder.h   |   2 +-
>   .../dc/dio/dcn314/dcn314_dio_stream_encoder.h |   2 +-
>   .../dc/dio/dcn35/dcn35_dio_stream_encoder.c   |  37 +-
>   .../dc/dio/dcn35/dcn35_dio_stream_encoder.h   |   2 +-
>   .../dc/dio/dcn42/dcn42_dio_link_encoder.c     |  16 +
>   .../dc/dio/dcn42/dcn42_dio_link_encoder.h     |   9 +
>   .../dc/dio/dcn42/dcn42_dio_stream_encoder.c   |  24 +-
>   .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |   1 +
>   .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c |  46 +-
>   .../hpo/dcn31/dcn31_hpo_dp_stream_encoder.c   |   2 +-
>   .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |  21 +-
>   .../drm/amd/display/dc/hwss/dce/dce_hwseq.c   |  15 +-
>   .../drm/amd/display/dc/hwss/dce/dce_hwseq.h   |   4 +-
>   .../amd/display/dc/hwss/dce110/dce110_hwseq.c |  36 +-
>   .../amd/display/dc/hwss/dce110/dce110_hwseq.h |   2 -
>   .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |  26 +-
>   .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |   4 +-
>   .../amd/display/dc/hwss/dcn10/dcn10_init.c    |   3 +-
>   .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |  43 +-
>   .../amd/display/dc/hwss/dcn20/dcn20_hwseq.h   |   2 +-
>   .../amd/display/dc/hwss/dcn20/dcn20_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn201/dcn201_hwseq.c |  18 +-
>   .../amd/display/dc/hwss/dcn201/dcn201_hwseq.h |   4 +-
>   .../amd/display/dc/hwss/dcn201/dcn201_init.c  |   4 +-
>   .../amd/display/dc/hwss/dcn21/dcn21_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |  39 -
>   .../amd/display/dc/hwss/dcn30/dcn30_hwseq.h   |   1 -
>   .../amd/display/dc/hwss/dcn30/dcn30_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn301/dcn301_init.c  |   2 +-
>   .../amd/display/dc/hwss/dcn31/dcn31_hwseq.c   |  54 --
>   .../amd/display/dc/hwss/dcn31/dcn31_hwseq.h   |   2 -
>   .../amd/display/dc/hwss/dcn31/dcn31_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn314/dcn314_init.c  |   2 +-
>   .../amd/display/dc/hwss/dcn32/dcn32_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn35/dcn35_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn351/dcn351_init.c  |   2 +-
>   .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |  15 +-
>   .../amd/display/dc/hwss/dcn401/dcn401_init.c  |   2 +-
>   .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   2 +-
>   .../amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c | 128 ++-
>   .../amd/display/dc/hwss/dcn50/dcn50_hwseq.c   |   4 +-
>   .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |  16 +
>   .../amd/display/dc/hwss/dcn60/dcn60_hwseq.h   |   2 +
>   .../amd/display/dc/hwss/dcn60/dcn60_init.c    |   3 +-
>   .../drm/amd/display/dc/hwss/hw_sequencer.h    | 272 ++++--
>   .../display/dc/hwss/hw_sequencer_private.h    |   2 +
>   .../amd/display/dc/inc/hw/stream_encoder.h    |   4 +-
>   .../amd/display/dc/inc/hw/timing_generator.h  |   1 +
>   .../display/dc/link/accessories/link_dp_cts.c |   2 +-
>   .../drm/amd/display/dc/link/link_dpms_v1.c    |   2 +-
>   .../display/dc/link/protocols/link_hdmi_frl.c |   2 +-
>   .../amd/display/dc/optc/dcn20/dcn20_optc.c    |  14 +
>   .../amd/display/dc/optc/dcn20/dcn20_optc.h    |   1 +
>   .../amd/display/dc/optc/dcn30/dcn30_optc.c    |   1 +
>   .../amd/display/dc/optc/dcn301/dcn301_optc.c  |   1 +
>   .../amd/display/dc/optc/dcn31/dcn31_optc.c    |   1 +
>   .../amd/display/dc/optc/dcn314/dcn314_optc.c  |   1 +
>   .../amd/display/dc/optc/dcn32/dcn32_optc.c    |   1 +
>   .../amd/display/dc/optc/dcn35/dcn35_optc.c    |   1 +
>   .../amd/display/dc/optc/dcn401/dcn401_optc.c  |   1 +
>   .../amd/display/dc/optc/dcn42/dcn42_optc.c    |   1 +
>   .../amd/display/dc/optc/dcn60/dcn60_optc.c    |   1 +
>   .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   2 +-
>   .../dc/resource/dcn10/dcn10_resource.c        |   2 -
>   .../dc/resource/dcn35/dcn35_resource.h        |   1 +
>   .../dc/resource/dcn42/dcn42_resource.c        |   7 +-
>   .../dc/resource/dcn42b/dcn42b_resource.c      |  79 +-
>   .../dc/resource/dcn60/dcn60_resource.c        |   7 +
>   94 files changed, 2369 insertions(+), 949 deletions(-)
>   delete mode 100644 drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h
> 

