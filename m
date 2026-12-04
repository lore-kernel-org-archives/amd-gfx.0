Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E50606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 15:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vOjv7dQL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 092C6113027;
	Fri,  4 Dec 2026 15:48:38 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012005.outbound.protection.outlook.com [52.101.43.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 193A3113024
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 15:48:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X8C8Q/bt9RWkD8VrXc8wNZt42tG9NFYNW2yVeDAPVhqWUTD5k3xCTi3MbvWB/JWttA5VJNpk7Ma13TfHcXvB4EkPiEz05PljUzsvQ8tulamMHRGAriPTJTpvtcadicK2ej0VfVUS09H185Gv7n9Lgvgd0t1SWBEYLXg8TJ9a+ULf0NWd9gcGsG/Zp6jvb6S47YAIwPpSne+YsuJ1vgjsrgWXUI1xWv4G+7JWp0A5wfcdyH1kqr218ScwZhKx4wYuKO+dnk4OhTWVqGHenCm33s2CsJ9k93ymheKS7aZUlMswog5n+dwMddM9rkuvYxf6D6qkuDM/25MvYu/WBPUkoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uzTZTVSkQ6bcYRI8c5ADqOquOqH0gGkw78wUxOYZDBM=;
 b=n1nLVYLEW8kJyaAM2tiUYMCN+9GnSvKJcQ3SmibXYanbSwjIYv4y5mES3NBQlyYwJPeJbqVnyuyp+PD6AoHB0EU9RZ2DfFTX7BPrDThBD7+qv8zIcwE7XkBgDhWmeuyPhNv0Eg65539vn7NA+Z6J8R8UNwL7WmME7UpqXyYmpbp4dWWdbP1gCzOW4sG0kgclxDcfmiDXed3DxYCBSAnKZ7xjHkDL0KfdF7112vP/sbLx8xauxmH+D/uZYISaFW/R6r31tzU5gtr36cycVhwoXyNkWyFme97uogVoh1tGHxETo2zzpV371Id6o2mPEc49yPppLnGl4PwCve55D0WkfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzTZTVSkQ6bcYRI8c5ADqOquOqH0gGkw78wUxOYZDBM=;
 b=vOjv7dQLMFPZuZb8rowhjIRakRvZI994DqAIv7w+RjNCt6fM7q1tYF7VaPryG/2MmyDb01/VGHH2FI4c2YxtlPMHUwgmH7CKnIc2VN9Yz6P7egVoK7OVtz6lpyX8JhgRb7HYLHnGPFHHzXRmsoV7NNI9RPSLfPMvoIqD3h9YNXk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW6PR12MB8705.namprd12.prod.outlook.com (2603:10b6:303:24c::18)
 by DM4PR12MB7575.namprd12.prod.outlook.com (2603:10b6:8:10d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 15:48:29 +0000
Received: from MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321]) by MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321%7]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 15:48:28 +0000
Message-ID: <241d5d7d-d4d2-4c64-8afe-6349e670888e@amd.com>
Date: Fri, 4 Dec 2026 09:48:26 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/30] DC Patches for Nov 30 2026
To: George Zhang <george.zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>,
 Fangzhi Zuo <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>,
 Ray Wu <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 James Lin <PingLei.Lin@amd.com>, Chenyu Chen <Chen-Yu.Chen@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0174.namprd03.prod.outlook.com
 (2603:10b6:303:8d::29) To MW6PR12MB8705.namprd12.prod.outlook.com
 (2603:10b6:303:24c::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW6PR12MB8705:EE_|DM4PR12MB7575:EE_
X-MS-Office365-Filtering-Correlation-Id: 3baec3fd-93b0-470d-5afb-08df521e09fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261028144727099003|261021123027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: nwQe12yZNNNUBA6t7xjS/33K5Om1UJwx1Vz5m7e4TGC8KAK3EPSZcl+/Ej/oax/rNXGTN3Q6vRghGfQpNDYs9+DaTGlBQQMuvJY0xjhUSSy6Wx0ih2SgL5gvuwzn1T/bA4jVWxVklD7SzcM8tCXp9rgcU4zWeChmu6Kphao6CfLi6ahmWjCWiixjIaL+S0jcCapq7Wq5tPmPi+7SzRWf8P4BP1xVuSnIrJtzXcz821P8VGqw3Fyjusc52FH1/X7tK26C4HgdZKZGMIDGmoh+vMFcX9glwPoapr6CJhoYP2hfgUb+agTNA8psmb+NcysP2FMECQqwl7ksGnqvVH6rAsa3wBlld2EOSPQy3WGEOH64lXvr7eSoayxoxlqgeYSsKL1Vhb6MF9D71RtMRHbPpNeKTthCHgxOBmWLMGRLkPqpEbNMzZRupt93F7LN6GdHYV8fqsaJ/s4tZ3oHs7llVZRXoHXA5jpPZ8PQEMagHwAWvojdCYos+E/UQ8+C3cBD2737LGzKHcnEyTtuB/Sk9IylOxDIh7t/GPFVrNwQxJyOwFxqoaUOGNSeIaAOftjbmoc2kxXsHRVSr7O3NDlpjkehvfU5NxY6xR8Ocy0oQvprZXQ/frjgsgxTCzU4lPekWlqTYrm2gRxfHQEZJSAEzQF8pv9Gc+N7yaWPgTLptCI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB8705.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261028144727099003)(261021123027099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NGNCaXlSbmdvcE9EK2xuZ0RTMEpYemx1dWIyT2VKaU5lOHF2b1dsOS9QK1Ry?=
 =?utf-8?B?NnlxWjFaZ2EzZWY5RnJuRlBwU1c0K1lZaXBKcFNOWW9wamovZVoydUF5WFI3?=
 =?utf-8?B?N3RGc1ZBSnF6Z0RxRW1obzloNmRyVi9zY1lEbUJtQXFiS2FwaGNzTk9tdDdQ?=
 =?utf-8?B?amhxSStjQmlQWE1GcE5qREdrVHFqZmQrdEJDM1RjcTBENENRZVhRQ0thZDlk?=
 =?utf-8?B?RGY4NDMxYVRYMytjOUVYQ0U4MUNuM2FkM1ZXN3lHSlM5c1JYMFAwSDJraTFl?=
 =?utf-8?B?L3laT0MxcnltUGd4TDNFdERqZmliVjVzc3Jyckx0dkVBWnRYdmRLVzB0SmNu?=
 =?utf-8?B?Q3NmUUtxTmFpQkliK2ZXbGpiVW9xNmJIMlBFR2RUcmk1VlY1R0IweFRvckcr?=
 =?utf-8?B?WEFZQUhXSzJIN2JFQ0lHendkRUo1VEZFbVZSME92UzBrS24xOENFQkdUUUdE?=
 =?utf-8?B?OG1acTU3Q2JkWVdFRXlEeWlNenNuME85QlFodWxMTkkzOTMxYUZ2YzQ5MU9n?=
 =?utf-8?B?b3dRMmQyTXVvNENtMmZubDdHZkhxOFJYRXFtdDltUU90QlpEaDRGKzYyem5S?=
 =?utf-8?B?aXQ5REtoVmZnQ2NJRlA4Tm10eEdjeUIyaGNCZ1VUSzBwMmlGNkpqa1BaMkZN?=
 =?utf-8?B?bE9GMUJaNlFDK3Rqa2R3ZlpnT3ZBSGdTSnhHM2dVR2RPSU1DbVpIMSs0TnJt?=
 =?utf-8?B?SkNWMDRyN3BsREVQR3FDaDQvVEJzeWJsTGI5NFFEc2tCNE9PWjlOdHRnL3FW?=
 =?utf-8?B?MFRScHNONjNDdTQzbmdNdE5PbERjZXlNSkVRUmhpS3ZKS3N2MkpRTHVyOHhK?=
 =?utf-8?B?S0VpcmdJQXRoanFTcDVEa0o4c1QxcGc5NkowSmRKV2dmWmRvbzU0THlReTN5?=
 =?utf-8?B?K0NxZDUvSjMycm81d2FYdUE4cTRzYzJzVm95Sm9qT3B2Q2pjN2hrc1hzcHdJ?=
 =?utf-8?B?V0pCTDM5akNWOFlldWpPaFgycDdzY2lqREVSazNxdEc3eCtVNHNxTGFySGNi?=
 =?utf-8?B?d2xBUDBzTEpxT1FORk5NUlA5MzZVUkNOQmdrblVoeXh6bmNhTzAvUGw5cFNV?=
 =?utf-8?B?SWJtMWc0N3Q0K1VoNmxOcHY0ZHBMSFVlbENQT0lPVS9yc0ovbWJ1aFduMmg3?=
 =?utf-8?B?bng4OTZUVHdSQUhqRTliV2svOTl3ZnlXcGpZNWRCcUxBOFFQK3QxWFFNYnJp?=
 =?utf-8?B?YWpnelRDMHNzdUZwNHNkV2pWL2xHb0hSS2x0MWpkSGpZSU16VUhObEpSbHI1?=
 =?utf-8?B?QktaVWsxNHhST2hKT1B5SDBFZU0waFJra3R6d21KMTg5cXVoRERuNlhBa1ZK?=
 =?utf-8?B?YUltSktiS1ZKYys0Y282WEM5aHdTdDBCNEYrNW52S1F5VVg5QzRNb3lBNC81?=
 =?utf-8?B?eFh6bFA5b2x5K1NBRUVuM0FONVdydWJ3T0MyellnUGZoaUdoenlVMmxoZFB1?=
 =?utf-8?B?UTRjeVVVMUlVbWRKcEM5MlFtUVdyekRNdFlHWDB6NzB6b3lnRGhQak5LK0sv?=
 =?utf-8?B?T2RCSHRTV0NZZkJyK1R3VUZPVC85M0ZBdzd6M2xBTXBSQWkyaWpPL1dERXdR?=
 =?utf-8?B?V0R3RWpOMURZSXc3aTB1WGVwdmJ1dC94ajRMQmVUeUhBTzBEM2FaVnBrOWk5?=
 =?utf-8?B?a3hrVzBJeW1GS3hUZVBmM0dvaVZUeUt3T3JkR2IxK2l3QVJOQytQN2ZTeUM5?=
 =?utf-8?B?cVlLdk9veURKZDNFOUVsUVJwOVd2d2lOZGt0cjkxZkVDano2d1IrUlVvYWdk?=
 =?utf-8?B?Skk4TDljTEMxZXVwcHZHYVpZa2xyNStDcXJEQzR3aDBWOTQrbytLalJLcnJw?=
 =?utf-8?B?ZWVCVENrSzQzSHR0UWdSNmRuSzBWMVk3bWF2SGpMVFl0LzFlK3hXNVVnMWxL?=
 =?utf-8?B?T08zbXNWN3g0cHB6aVlvdkJuVXpGa015WHVZTFhTYkxYWFhONElYbmdZd1Vw?=
 =?utf-8?B?aUpDL0U4d3dUcVhXTHNLdU5yTkxXQkZhWGdGYTVEelJIejExQzRkWWZ4MFRZ?=
 =?utf-8?B?TTFna0FHc3k2aWo0WlE2TVMxRHY2eS9DRFFGZy91MDV2cmtrOTdvR2lMejVh?=
 =?utf-8?B?Y0JpNHA5N3FMNnlCY0FIOFRyQjhacHhGRkVCQjNnYTlGWUErYWVKc1BqeGN2?=
 =?utf-8?B?OWhxYkVsTXFDeUhNUXRHbENZdnNxMVJCeEYvVHVEem40WHZWS0M5UUVkT0Vx?=
 =?utf-8?B?ZmxpY1ZqQ0ZTZDRZYWRzSm01VVV3UmZxU0VjTjdndnRoWnc1VTNwOWZpQXZa?=
 =?utf-8?B?dFpxRnJGbVdmWHJpZGdQRWNzNk84RmgrYTlFeUhQNE02ekt6UEtGdlZvSU9x?=
 =?utf-8?Q?jFnaftWlbYkAn595uC?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3baec3fd-93b0-470d-5afb-08df521e09fe
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB8705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:48:28.2454 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BIdjExJG+nk8RsRcChE3VkorNytJGqzCa1kBAhL7FA7N48B8NmydD8oL00gehqOub5b+uZ15E6VeY/8rfhXEMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7575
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is
Reviewed-by: Alex Hung <alex.hung@amd.com>

On 12/1/26 14:22, George Zhang wrote:
> This version brings along the following updates:
> - Harden AUX handling: clamp the AUX reply length as unsigned, keep the
>    DPCD read result signed in the MST ISR, and copy only the status byte
>    on a DMUB AUX write status retry, with a test for the reply copy
> - Cast the clamped rate conversion
> - Make BLS sequences compliant: split HWSS_CURSOR_LOCK into flat BLS
>    operations and make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
> - Account for downspread and DFS in clock validation and read the max
>    LSDMA bandwidth from DMU
> - Precompute EASF lookup thresholds
> - Add pipe init to core2
> - Fix HDMI FRL no_timeout behavior
> - Re-enable driver-controlled HUBP/DPP power gating on DCN42 and DCN42b
> - DC2: program DSC on one stream, program YCbCr output, flip every DPP
>    pipe of the stream, skip streams with no OTG master, and sync OTG
>    timing in the non-seamless commit
> - DC2: add a per-ASIC default for DC2 selection and report BLS step
>    overflow behind a debug option
> - Disable Replay and PSR across GPU reset and correctly block Panel
>    Replay on MST
> - Cover gamma 2.4 and 2.6 on the wide curve
> - Improve P-state admissibility logic and revoke alternate channel
>    P-State before pipe teardown
> - Refactor Max VStartup calculations for DCN6
> - Add VRR support on direct MST sinks
> - Move shared dcn401 builder code to its own file
> 
> v2: Fixed the incorrect cover letter and added missing patches from v1
> 
> Charlene Liu (1):
>    drm/amd/display: enable dcn42b hubp/dpp pg control from driver side
> 
> Dillon Varone (2):
>    drm/amd/display: Refactor Max VStartup calculations for DCN6
>    drm/amd/display: Improve P-state admissability logic
> 
> Fangzhi Zuo (1):
>    drm/amd/display: VRR Support on Direct MST Sinks
> 
> Harry Wentland (1):
>    drm/amd/display: cover gamma 2.4 and 2.6 on the wide curve
> 
> Ilya Bakoulin (2):
>    drm/amd/display: Account for downspread and DFS in clock validation
>    drm/amd/display: Fix HDMI FRL no_timeout behavior
> 
> Ivan Lipski (2):
>    drm/amd/display: Read max LSDMA BW from DMU
>    drm/amd/display: Revoke alternate channel P-State before pipe teardown
> 
> James Lin (2):
>    drm/amd/display: cast clamped rate conversion
>    drm/amd/display: Allow disabling CRC capture when the stream is gone
> 
> Leo Chen (1):
>    drm/amd/display: Re-enable HUBP/DPP Driver PG on DCN42
> 
> Peichen Huang (1):
>    drm/amd/display: block pr in mst right
> 
> Piotr Maziarz (1):
>    drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS operations
> 
> Rafal Ostrowski (1):
>    drm/amd/display: Make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
> 
> Taimur Hassan (1):
>    drm/amd/display: Promote DC to 3.2.410
> 
> Tom Chung (4):
>    drm/amd/display: clamp AUX reply length as unsigned
>    drm/amd/display: keep the DPCD read result signed in the MST ISR
>    drm/amd/display: copy only the status byte on a DMUB AUX write status
>      retry
>    drm/amd/display: test the DMUB AUX write status reply copy
> 
> Tomasz Siemek (2):
>    drm/amd/display: Add pipe init to core2
>    drm/amd/display: Add a per-ASIC default for the DC2 selection
> 
> Tony Cheng (7):
>    drm/amd/display: Program DSC on one stream in DC2
>    drm/amd/display: Flip every DPP pipe of the stream in DC2
>    drm/amd/display: Report a DC2 BLS step overflow behind a debug option
>    drm/amd/display: Program YCbCr output in DC2
>    drm/amd/display: Skip a stream with no OTG master in DC2
>    drm/amd/display: Sync OTG timing in the DC2 non-seamless commit
>    drm/amd/display: Move shared dcn401 builder code to its own file
> 
> deguo (1):
>    drm/amd/display: Precompute EASF lookup thresholds
> 
>   .../display/amdgpu_dm/amdgpu_dm_connector.c   |   44 +-
>   .../drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c |   12 +-
>   .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |    8 +-
>   .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |    5 +-
>   .../tests/amdgpu_dm_connector_test.c          |  130 ++
>   .../amdgpu_dm/tests/amdgpu_dm_crc_test.c      |    4 +-
>   .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     |   81 +
>   .../tests/amdgpu_dm_mst_types_test.c          |    2 +
>   drivers/gpu/drm/amd/display/dc/Makefile       |    1 +
>   .../amd/display/dc/bls_builder/bls_builder.c  |    2 +-
>   .../amd/display/dc/bls_builder/bls_builder.h  |    5 +
>   .../dc/bls_builder/bls_builder_internal.h     |    3 +-
>   .../bls_builder/bls_builder_private_types.h   |    9 +-
>   .../dc/bls_builder/dcn401_builder_internal.c  | 1817 +++++++++++++++++
>   .../dc/bls_builder/dcn401_builder_internal.h  |    8 +
>   .../dc/bls_builder/dcn401_init_builder.c      |   16 +-
>   .../bls_builder/dcn401_init_builder_legacy.c  |    2 +-
>   .../bls_builder/dcn401_non_seamless_builder.c |  125 +-
>   .../dc/bls_builder/dcn401_seamless_builder.c  | 1755 +---------------
>   .../display/dc/bls_executor/bls_executor.c    |  175 +-
>   .../display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c  |   35 +-
>   .../drm/amd/display/dc/core/dc_hw_sequencer.c |  305 ++-
>   .../gpu/drm/amd/display/dc/core2/dc_core2.c   |   45 +-
>   .../gpu/drm/amd/display/dc/core2/dc_core2.h   |    8 +
>   .../drm/amd/display/dc/core2/dc_core2_init.c  |   71 +-
>   drivers/gpu/drm/amd/display/dc/dc.h           |    4 +-
>   .../amd/display/dc/dc_api_dispatch/api_shim.c |   30 +-
>   .../amd/display/dc/dc_api_dispatch/api_shim.h |    1 +
>   .../amd/display/dc/dcn10/dcn10_cm_common.c    |    4 +-
>   .../amd/display/dc/dcn30/dcn30_cm_common.c    |    2 +
>   .../dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c |   43 +-
>   .../dml2_core_dcn5_funcs_mode_support.c       |   11 +-
>   .../src/dml2_core/dml2_core_dcn6_calcs.h      |    6 +-
>   .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |   19 +-
>   .../dml2_core/dml2_core_dcn6_calcs_dchub.h    |    6 +-
>   .../dml2_core_dcn6_funcs_initialize.c         |    3 +
>   .../dml2_core_dcn6_funcs_mode_support.c       |   18 +-
>   .../src/dml2_core/dml2_core_shared_types.h    |    1 +
>   .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c |   20 +-
>   .../src/inc/dml2_internal_shared_types.h      |    2 +
>   .../display/dc/hubbub/dcn10/dcn10_hubbub.c    |    1 +
>   .../display/dc/hubbub/dcn20/dcn20_hubbub.c    |    1 +
>   .../display/dc/hubbub/dcn201/dcn201_hubbub.c  |    1 +
>   .../display/dc/hubbub/dcn21/dcn21_hubbub.c    |    1 +
>   .../display/dc/hubbub/dcn30/dcn30_hubbub.c    |    3 +-
>   .../display/dc/hubbub/dcn301/dcn301_hubbub.c  |    1 +
>   .../display/dc/hubbub/dcn31/dcn31_hubbub.c    |    3 +-
>   .../display/dc/hubbub/dcn32/dcn32_hubbub.c    |    3 +-
>   .../display/dc/hubbub/dcn35/dcn35_hubbub.c    |    3 +-
>   .../display/dc/hubbub/dcn401/dcn401_hubbub.c  |    3 +-
>   .../display/dc/hubbub/dcn42/dcn42_hubbub.c    |    3 +-
>   .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |    1 +
>   .../amd/display/dc/hwss/dce110/dce110_hwseq.c |   19 +-
>   .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |  133 +-
>   .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |    2 +
>   .../amd/display/dc/hwss/dcn10/dcn10_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |   45 +-
>   .../amd/display/dc/hwss/dcn20/dcn20_hwseq.h   |    5 +-
>   .../amd/display/dc/hwss/dcn20/dcn20_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn201/dcn201_init.c  |    1 +
>   .../amd/display/dc/hwss/dcn21/dcn21_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |   32 +-
>   .../amd/display/dc/hwss/dcn30/dcn30_hwseq.h   |    2 +-
>   .../amd/display/dc/hwss/dcn30/dcn30_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn301/dcn301_init.c  |    1 +
>   .../amd/display/dc/hwss/dcn31/dcn31_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn314/dcn314_init.c  |    1 +
>   .../amd/display/dc/hwss/dcn32/dcn32_hwseq.c   |  102 +-
>   .../amd/display/dc/hwss/dcn32/dcn32_hwseq.h   |    5 +-
>   .../amd/display/dc/hwss/dcn32/dcn32_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |    3 +-
>   .../amd/display/dc/hwss/dcn35/dcn35_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn351/dcn351_init.c  |    1 +
>   .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   74 +-
>   .../amd/display/dc/hwss/dcn401/dcn401_hwseq.h |    5 +-
>   .../amd/display/dc/hwss/dcn401/dcn401_init.c  |    3 +-
>   .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   |   56 +-
>   .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   13 +-
>   .../amd/display/dc/hwss/dcn42/dcn42_init.c    |    1 +
>   .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |   33 +-
>   .../amd/display/dc/hwss/dcn60/dcn60_hwseq.h   |    2 +-
>   .../amd/display/dc/hwss/dcn60/dcn60_init.c    |    1 +
>   .../drm/amd/display/dc/hwss/hw_sequencer.h    |  172 +-
>   .../display/dc/hwss/hw_sequencer_private.h    |   22 +-
>   .../gpu/drm/amd/display/dc/inc/core_types.h   |    2 -
>   .../amd/display/dc/inc/dc_core_interface.h    |   14 +-
>   .../gpu/drm/amd/display/dc/inc/hw/dchubbub.h  |    1 +
>   .../gpu/drm/amd/display/dc/inc/hw/hw_shared.h |    2 +
>   .../drm/amd/display/dc/link/link_dpms_v1.c    |    1 +
>   .../dc/link/protocols/link_dp_panel_replay.c  |   20 +-
>   .../display/dc/link/protocols/link_hdmi_frl.c |   25 +-
>   .../display/dc/link/protocols/link_hdmi_frl.h |    1 +
>   .../dc/resource/dcn42/dcn42_resource.c        |    4 +-
>   .../dc/resource/dcn42b/dcn42b_resource.c      |    4 +-
>   .../dcn60/dcn60_soc_and_ip_translator.c       |    2 +
>   .../display/dc/sspl/dc_spl_scl_easf_filters.c |  478 ++---
>   .../display/dc/sspl/dc_spl_scl_easf_filters.h |    3 +-
>   .../workaround_manager/workaround_manager.c   |  122 +-
>   .../amd/display/modules/freesync/freesync.c   |    2 +-
>   99 files changed, 3748 insertions(+), 2536 deletions(-)
>   create mode 100644 drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
> 
> --
> 2.56.1

