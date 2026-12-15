Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C676C606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zqPHNEy7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 632AB1120E3;
	Tue, 15 Dec 2026 16:55:45 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011027.outbound.protection.outlook.com [52.101.52.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 882481120D5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:55:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LJwqYFBYc3Q3MYyQTwaZrNfPMiIKqPgXgxjyOc6LVHfJCBublmsRaHpDGgipOcADJpHlaMubOEmU85jG/TbaNZKed5sjmEFbXf81wCQZrU/p9YxOXRAL2eULBfvWJD7Khcj+zXCjtAkBFnL/pR8CzZ+xhENoTwTgWnGwym90KDaINfwLHRjSC8qSpAYqlPEIG7U7CxNhRlHAsnMGpTJaFtX1EaGTLM6E/iAn3C9xrtPIyN9bF+99I+7oyjCBDIIKriDjlxkqjA7h4w/odAfwqa8UR96wROdLGDTPjY8m3meM/W3nwlQVabBeiB+gp7f631xkLSuRX9rTZaiMat4v9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4JpQAo/fDmQJAFpBKgLVi22HQK1yIwQvAtBjkyekgUo=;
 b=FV6tZ/JyA35HCFF+Ib6vxQ0X0+A79rB+NNSqYnIfdNPQH7eUuFwEr14xoZOydL4l+KSF3PEpYvv2f6l5eItCA1uJvK8IgkX3xx/pSyRSrQ6LgakcJu5fwivD+QNk85Rn9xivA7Xao1RpCGMnGoO5azp76oqy9UHtRIU3kloLkn8fW69LbjVXGpRexhx598a8MnkdHnrOKGYMsrDOYrRUw9iEOGKaRcNPIogbJ6ddoNH0fY6zDzGS7BofyWUG6JpXumzLLdo4l4pKEXoYVteu6WLwzKiu0HX1OXvehAeFUllhFmT3OdKsuCinuaNOT2HkFIWdyKlJxD9RzzpRy7EH/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4JpQAo/fDmQJAFpBKgLVi22HQK1yIwQvAtBjkyekgUo=;
 b=zqPHNEy7taxIBI3jWI3ResQLVJdhAHp22auRtEYpCti8jO7WLFZOdLLsDZe9u/CiHzMhxas4qF4h+D+cfPsfeVXobMl6//Z509InLgtl7TkcWTz+uPqRosPZXwfd3c0gago0O+L/OEzc6tAuwsHLcjNrgIWyVQgWArDYXE5loz0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CH3PR12MB8709.namprd12.prod.outlook.com (2603:10b6:610:17c::20)
 by CH1PPF8423FDA82.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::617) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:55:30 +0000
Received: from CH3PR12MB8709.namprd12.prod.outlook.com
 ([fe80::cf6f:c170:e16:99c2]) by CH3PR12MB8709.namprd12.prod.outlook.com
 ([fe80::cf6f:c170:e16:99c2%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:55:30 +0000
Message-ID: <634f4fad-c723-4f8c-909c-4c03fffc70be@amd.com>
Date: Tue, 15 Dec 2026 10:55:26 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "drm/amd/display: Clean up FreeSync capability
 detection"
To: Mario Limonciello <superm1@kernel.org>, amd-gfx@lists.freedesktop.org,
 alexander.deucher@amd.com, Haoming.Qi@amd.com, harry.wentland@amd.com,
 sunpeng.li@amd.com
Cc: Alex Huang <Alex.Huang2@amd.com>
References: <20261214225148.554179-1-alex.hung@amd.com>
 <212568fa-3078-44bc-be43-9bf7c7d14d45@kernel.org>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
In-Reply-To: <212568fa-3078-44bc-be43-9bf7c7d14d45@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: QR2P297CA0009.MEXP297.PROD.OUTLOOK.COM
 (2603:10b6:3d0:6a::12) To CH3PR12MB8709.namprd12.prod.outlook.com
 (2603:10b6:610:17c::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB8709:EE_|CH1PPF8423FDA82:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f43866f-d173-4596-3295-08df5acc39c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|18002099003|22082099003|10067099003|261009223027099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: PrYc+iyHn5Ez6fjhc11SDnxRnlXnERJD+Qrt8MFXf7Jc/qNHf1/r/xQFlaxm2schCuc+islLc10c/F3ZYvYSjTBFFCqEcfMCTaeafBTckVFnC2rm3CVc1AkVNqZWNn2UuaRzN4qKbCGMwSq07eQpHCmgm5t03ru2wj5uf21kkkMzfVYrb1UFxtDZ/TEECcIRosW38qfOlyUHv4yeLbTA1iKXCcsGs/+MTCNh7AR/BKRQiV/1Kp3834zg7EtTX3rcNi/2Nx7hNcvlMTGD9JZK2d+KLxzZaN2DIw/unwDZM6xG6ML4h5NFli0sUqcgJdITC0haCyO6xu4gGlLZhWKMrb2nD2drwBh4w9MGoJffTob4ZFF+74uGK6zxxdALruSXLLLdlE508v63TGiYj0OIcj3SmLe8KPY/0AQMKnBSGTP5wQzhKo2CAVS04SncO2DFLNj8AomTJOkifCND2E4uXJgXlzSVajR+pJc9uXvYxRzJg2tJCIXKjQ9q6NRTyRe9q/7nRWONBesH7VOg8yg1Hnd5q11IjihwaWSJxl/piPMpzSgQqpQJQU65qJjfPzNFk0sP5480ZGIbE96M9EdaP6OtKMe2zbCTP9hXnxvuAlU5WQhfkVGBnTlwtBoa406jIoydZ0zZSoL2/+OsQ3BY+tGAxk57VpXSwm5W9WO9O+U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR12MB8709.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TmpScUQ5ZWJHTG9kN2RyTEd4d1FwNWFMUHZ6U2JBbUQzaE03bXBHK212a3Rk?=
 =?utf-8?B?Lzl6NzYrSW5uYjI1MDZFTWthVklwaGJndVVURy8vVUJSb0VZMzhMUmtKWExS?=
 =?utf-8?B?dHhOVEZPdFpvQldTNURSZFVjcWRvOG5VSEx0MTZJbUxYTnlIQmVFRHY5cE5z?=
 =?utf-8?B?UGhsbUlibVYxMm9mMW5nc3JFeElkNTVUMzdZdHpJbjBNcUtBcGNVT0FJbC93?=
 =?utf-8?B?cjhybEZqaCtLUENRTUdiUjZqZFhxa3NZMlpWL1UwZVJXemJKcjBNd3dFby9P?=
 =?utf-8?B?aUFZM1VyVzVabU5nU3EvWnNXWDk5ckMwNnZkaWVFWTRhaS9xRFJlUXNvUGFM?=
 =?utf-8?B?V0pBSHloWk0xckZsbmM3cURDWjdLak9KR2hMblh1RmJ5Mmh6Yk8vc2VsV04r?=
 =?utf-8?B?dEp6cHN2OUFwNmpabzAwbkV5SHNpbTlzNStlSjJobitVZGIxOFZZNWhKNkw1?=
 =?utf-8?B?MkxHMFEvSUNDY2pha2daNytZb0lBZHpuQ0hzS0dtRzA5bGQ5Sk5HZFhySFhP?=
 =?utf-8?B?LzhqbWR6TUM4Y09IclYxQlAzWXZ0NVFjV3RmQjlPdk9jRGVFeEQwWkVDQmFt?=
 =?utf-8?B?YlRXeFNZK2tmaElaS2xaVmp4dVBBQVVQNVpyMmR3RTVsQkp1YkdsUTMyM0Nv?=
 =?utf-8?B?TWZGU0F5WldOb2lMdHlKZXpWT0dCNFJqMjd6ZENET05Cd2w0WmxqYkZqcWN0?=
 =?utf-8?B?c3F4bm1LS0R1R1VTMkxxdU9yUVJoTzUyNGY0cWJZNXpJS3pVMisrN05JWmc1?=
 =?utf-8?B?SmVWbzBzbFR6aWRyL0NqYXhBVE1lMU9VRHc3SW5McWx6K3J4M25RQ0JsazYr?=
 =?utf-8?B?UHkyVkNDcXFub2FyejdPN3p5SktrbDJyVzdEVlE4NGVEUWxxODNNbktLZnEx?=
 =?utf-8?B?aWVYVDNLY25BbXFHODNoSkRhcG5PRnZ6SUhjTFo0L2M3cEZma0l5MlRLNnF4?=
 =?utf-8?B?MHBtOWQyTEJvNGlBY1lBejV6OFZQb0xqS1Y1YmFNT1Q3TEFvUWNhdjh4YjZt?=
 =?utf-8?B?azZVVkRyZnhxaE8zNHppK2VQSkx0aXU1aTFkdnpFUXA2eVVjQkc5REhTSW9Q?=
 =?utf-8?B?WFpRMU5JWWxtUEY1TFlpODJEeXNRR0NJMyszQ05NQ041NlM3bWRLMGdYL3dl?=
 =?utf-8?B?c0dmY1lqUzZyVEVCVi9YckxYSDUrZ0pPajgzV3ZwTHNsRFN6L0xPN0JuYVBT?=
 =?utf-8?B?d2lSUW83NEduYW5jaDlJWGVHMUlXRWN5OU1qbURMVElvbnFTVXRCUXRKV01t?=
 =?utf-8?B?RlprbDVkWGtTVEpacnlwWVRhS3paRXZ1UEd2bWFjVlhVWitwZVFXS0ZVdmVP?=
 =?utf-8?B?QU5lRE5NOW13K0pHTEMvdDlQdi92MC81WFpIZUhJdjVjak1lZkFoNXllSVdq?=
 =?utf-8?B?MlYvWEludFFwakZWK05HZkZlVnc0L3hUaklCRGtlNjdzeHVwckNnOXZNajZz?=
 =?utf-8?B?U09VM21WOFZjTCtOOUk2MllVRGY4d0tqWGJBVy9qQnZoYTZWNzlTOTM3dDNk?=
 =?utf-8?B?bjlRTTlXNUlZdVF5czdhTkhhTGxJZUR1UTNhbSt5VXpVcjFkN3g2SVd6UzlX?=
 =?utf-8?B?MnBOSTU4YjhoWHhtaDRYd1hPV3cwR05aM0hOeEhYQ1R1OG53UDA2ZGE2MTB0?=
 =?utf-8?B?ZW1XWDhsQzR2am81a3E1SDY5V3Bja0h2bFJCSkRYUk9CYjVjM0MzR25FMGh5?=
 =?utf-8?B?RnZpTS9hdnF3VUZGVjQ4aWZ4SUpSelZuL0pYY2MxZlZya1RobEUvL3NqaUxx?=
 =?utf-8?B?Q3BvaTNRbjNmK3JZblJyWEVuNlZNelVlRHJHYnA5SkZQZFRJWjhncmZENW5L?=
 =?utf-8?B?clpueUZXV0FQTXpkTWVxNW5KMG1kY0M3RUZqd3VrQUZvbGJ4UGZlUDlpQ3E2?=
 =?utf-8?B?djBkUUJsT0FSOEx3Y3orTzlLbk5XR1BzeHRiMld2eU1ibWJJaWRLQ0lqYzNn?=
 =?utf-8?B?L1hWRHlqcmordk8yMVpmUENXc0NTRWxnT1B3SUdvTklkOWFhUXdmd1BRem5r?=
 =?utf-8?B?VXNaZVk5SDBmZkxzbWlCMk5ZeTVNOTFLYXBzT1NZaEg5ZklQSEpIYkphS1d0?=
 =?utf-8?B?MkI2clgwMy83b2dzdUxubHE2YzRLVWxWU3puUzJMS3FsQjJ3cnVJVlJiVzlq?=
 =?utf-8?B?V2xJSnpVTDRVd2I4Y2d6eTlNVnB1OVdlMDBLb1NNTUZxQ3JmcGZUeUlGZCty?=
 =?utf-8?B?eDNxRm1ZU1lTQ3lDcGUxVjlwTmtWY0UzWHQ2bFpiWmhGby8wak1ET1FjRE43?=
 =?utf-8?B?dmVLWkZmNkNBRG1GSFp3QklRRlE0SHM0S0xyV0lUYVlYRFBvYTZyOHNKOUdY?=
 =?utf-8?Q?X2RbDUrbR+CilKD00/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f43866f-d173-4596-3295-08df5acc39c4
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB8709.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:55:30.1093 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NCni88nFGQ6SEpjq2kTGydIiEG3l/N6DIW9Vxm8pNvcBY2WQ27irjBz8LIFPke23uYaHugAKoZc2MKzwkwPCJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF8423FDA82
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 10:18, Mario Limonciello wrote:
> On 12/14/26 16:51, Alex Hung wrote:
>> This reverts commit ee28f3446dde3049c23ff647fcdab2f9c4944876.
>>
>> Pulling get_amd_vsdb() and applying the AMD VSDB refresh range globally
>> in amdgpu_dm_update_freesync_caps() introduces several regressions:
>>
>> - DP and eDP sinks report the AMD VSDB refresh range instead of the
>>    base EDID Display Range Limits, breaking
>>    igt@amdgpu/amd_vrr_range@freesync-parsing when the ranges differ.
>> - Sinks with an AMD VSDB where freesync_supported is false skip the
>>    monitor_range fallback, leaving min_vfreq/max_vfreq zero or stale.
>> - DP sinks without allow_invalid_MSA_timing_param still populate
>>    min_vfreq/max_vfreq.
>> - The PCON path applies the VSDB range even when amd_vsdb_version is 0.
>>
>> Revert to per-signal AMD VSDB lookup and refresh rate range handling.
>>
>> Fixes: ee28f3446dde ("drm/amd/display: Clean up FreeSync capability 
>> detection")
>> Cc: Alex Huang <Alex.Huang2@amd.com>
>> Cc: Mario Limonciello <superm1@kernel.org>
>> Signed-off-by: Alex Hung <alex.hung@amd.com>
>> ---
> 
> This is one of those cases that went through drm-misc-next because it 
> was part of a larger series.
> 
> Can we make sure that the failure happens on drm-next before reverting 
> in ASDN?  If it doesn't happen on ASDN we probably need to rebase ASDN 
> or bring more back from drm-next.

Thanks for reminders. The issue can be (was) reproduced in a branch 
contains all four patches in the series:

drm/amd/display: Remove unused DMCU/DMUB EDID CEA parser
drm/amd/display: Clean up FreeSync capability detection
drm/amd/display: Use HDMI FreeSync range from common EDID parser
drm/edid: Parse AMD VSDB for FreeSync refresh range
