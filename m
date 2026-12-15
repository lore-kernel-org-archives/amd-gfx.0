Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE51606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5ANeZb6V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DE8910FF6B;
	Tue, 15 Dec 2026 14:11:17 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011066.outbound.protection.outlook.com [40.107.208.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEC8110FF6B
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:11:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qgJI2hBvnoMu+zLvhyfD9jMxN9v2O/v3MzUF6lOIG4CvoXwRU13NGxkALdk0OyiQVog9GIC7FHc+gu/EUGTnaY+oCG7v3VBch17rA/U1doJ+Ohe3WKKB7o3EwDp5szxP0Q0LhDpIqSAJJTPTYc6XasEjRBgcyJsbrr86tA7Om7rIr+ssms5m8s8aj24mPlJUWXj9acCYg/TgmutkoeblFlz8yVPj1yaRy5GS8ZDOup3PzZlHS3QfBMdhx8VRjyaWNTr7aqRmspGg3j6Rbohx+eaEWlPPWdZRqRMQ28tIStuwP4pcYgunHTkmgD5B6y3ugU+Iwhts946k68x92RKHfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nqdAVf6SOFTS3EZflmsYzjkVByxe4MQnfPbDm9ZlFm8=;
 b=YcvdnEQeUsto31h+yH1ideDcnZ0+uDcMhEbJJ9WfRFxRmDQOayRJxjA6uWQliuoDscyTD/oHxCyPMvzbyyUs5M9UHlVE9hT+MWsx7Ol6NskX5yi+ks9Mqoh2/s9E7Uv+/KkyyKr7qyD8J1bjas4YAf8zV40ZuWTltYZAcithuxuXUykfVUiWcEF4wFeLRfEtHvWum/YDsoyZm3PTtWGO7krIblBdOF8VfqST98cjwEzTvSvBhR/SWa5sVWayYB2RKnld5iH/StOP0b43yWeFukYFSVDlHKMNXVzS5U/8fI5q5gK/h6tGapzEX0Uw8wSvJX90xZl8qJOihZ7AD1Nkfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nqdAVf6SOFTS3EZflmsYzjkVByxe4MQnfPbDm9ZlFm8=;
 b=5ANeZb6VQfIvOJqw9sC0OPFKrGRxh1f+mgck1R97R4Tv3Z7xK6KS6lzTzG1sl6s4TkWENqW6IXXOKQpvl2AlUbyyQ2OTSJMwBnLK2xaoBM70L7q3d23575scSQLFst6gvkC40K2PR+nN/DmEPS7CR1jNeqRKlJP9W+JQOkvaJZE=
Received: from BL1SPRMB0008.namprd12.prod.outlook.com (2603:10b6:208:39e::17)
 by MN6PR12MB8513.namprd12.prod.outlook.com (2603:10b6:208:472::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 14:11:05 +0000
Received: from BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f]) by BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 14:11:05 +0000
From: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 =?iso-8859-1?Q?Timur_Krist=F3f?= <timur.kristof@gmail.com>, "Zhang,
 Jesse(Jie)" <Jesse.Zhang@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Thread-Topic: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Thread-Index: AQHdi8/rUoy6wcLtL0etKE5unfLpPLdd/fIAgAAWPWCAAAb/AIAABYyAgAAC2FA=
Date: Tue, 15 Dec 2026 14:11:05 +0000
Message-ID: <BL1SPRMB000843929E2575166E42E354ED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
 <BL1SPRMB00087702332681D89CD370DAED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
 <c804c3d1-6046-4909-b0fd-102c4d2dc222@amd.com>
 <b437328e-ff1d-4111-9ae2-29b0c26d401e@amd.com>
In-Reply-To: <b437328e-ff1d-4111-9ae2-29b0c26d401e@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T14:07:19.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1SPRMB0008:EE_|MN6PR12MB8513:EE_
x-ms-office365-filtering-correlation-id: f49ad3fd-24ac-43b4-2ac5-08df5ab54235
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|261021123027099003|10067099003|261009221227099003|261009223027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: idIlU+Q5bXz5eP9H1SePEkJccRSNI5y8Xd1yBWXjxXSH+yEoT94+L/Hs6yF9b/KcQ06krphLFflpmJz4JBHTgoZvCCH54eeyEljhVlQ1vGNJi0xLIoNlHusa6us1/GiVSkpFgMDklo1GnjJrNmO7dBancjw9NIIT/rCdUeWEZ8MFsBDJCwSbKKktB9Q+MbG8cp0V4IZP4P9fJxFuePaK2/Sgs8n2hbKaisx6qQQUCP47Hb7HkKcxIfZ77Kf39EbVu3GnSabPa/haL7h7Nn6KtwqYSVR33O3FDMbKn0X+88IzOTbNY+RfyvFBVjCZuEOmmqhkzZePCn85MgP2ohCz9B/1/EFFyjTSf/GvRzUInja6jKpIYPXJdkSupOCkPLqbAOCS6glrlDUXNNpqy92ODSYufnljRy7AJ+M11FnBiR9vBPxlVB+KPCGkkZDXYpHZShQsER0Oy2oQbgfe7kqoB+IGZSEk7HFPP0MRAa0iTf6ojhZrRqf77Wexx14u7GQH7dH9wezqgihywOCEDutmqYanPHHwswdkB4TsVh/oE/wVfLmwfAEajaiDp6sh4hsWCVUkdT/q1ggzc5vzw9NRW3LeWgFjnbVHx6FU4NpqxfuzkfX1wnXb26bG3Z42rZU681kRe8+teM2mwLIpBqyPKoVwWsTpH/dObCHCCVEedsdB7mk1YdJ5DI8HQjwKRk5m3aCUg0oeqvwZ8u1nbr/8tMAohiitS65WH3k+o9ai+8g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1SPRMB0008.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(261021123027099003)(10067099003)(261009221227099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?zOa8vQME1cDX2hCFkn7xgG6ajNZlpyaOyLMb8rPCY5O1cB3JFfl6f4g+X4?=
 =?iso-8859-1?Q?CboROZHxAbOLZFsa/y8wC9LCmI4H9H+67VhIvjKd4eMN35vOzXfkpi3/Vl?=
 =?iso-8859-1?Q?BywEu7jOX9DkFm8jIeNf5ia2iCamoB7DliNST4zjqRIZPyH5bhHHclvP2j?=
 =?iso-8859-1?Q?iRp3eIoZcMDrZdPkuZW+vdns8ySpsNFKzwbtnFVvqyA7PQKmzi2Z/pW17f?=
 =?iso-8859-1?Q?jpP8yLqroJ2fbpODgIWVuHFtP+kbATdXyC44iLJPfBOQ6TqHjFuZFiA038?=
 =?iso-8859-1?Q?LAMuyFXY6LoUyuZ/HC1Qq5og2mgRqcJPYtiZZp4UtaH2YERPaiPfcRkdLo?=
 =?iso-8859-1?Q?5iu+14BBqPM1/5J6M2PxEQsDuz9SQyQ4V0BxAqcq/5fBJjtV9BF6MV4S78?=
 =?iso-8859-1?Q?OXwj355MGSoiL1Z+QpATNEyVWc01Rv9/JOM3b7XKbw85lTeqVcwxhmakpY?=
 =?iso-8859-1?Q?DQS/MZDS3gi8P34eF8Y9Ycr4OmzM0kAjOKUrmq/hV/fkpMQuw4eBCAGm4m?=
 =?iso-8859-1?Q?wm5TsrPBCJpNeNVBqAuroj6CVBhciHBXY88MpCOIfFO2FLqqPjJujryOLH?=
 =?iso-8859-1?Q?P0CxRXl1rPzxEzFWppHVoSQHlL/K2R2NV+iEfLFSkeSeiMvCKjBhdIZbcr?=
 =?iso-8859-1?Q?rdrUBl/mWJrBk+X7/7VDUjkSk8LsKfg43zkLjZXfVq5RPhFfJB0PsMRdSB?=
 =?iso-8859-1?Q?pRMWkbb8SJ2Y2W0Rqq2xt5DhtYbwIRlRUDToZ59g5GA7kt6k4YmJxpRQfO?=
 =?iso-8859-1?Q?bw688EJjoO/8DwEuWQ5Ct6+VuK6pF8pnO4URW4mVCEDDkJiWz0tI4n9hlM?=
 =?iso-8859-1?Q?dAzbhy7ZRnNcha/3DoF5WqEfVPBMUfcxVGBFxMT+bBpVbSx6UU4q2RayxO?=
 =?iso-8859-1?Q?OYxef/KL2GEphzVpeK5SbP0eyAN6U4J82WIoII5He11ZEAAvoOc64x+vku?=
 =?iso-8859-1?Q?4SCB7D5M5/rYpQqaYvj7CtCjbwiP/k92hM2AybFmVDYGsxyvd4Pu+zwUSV?=
 =?iso-8859-1?Q?l0jOXBSYNd+81Mpv+VzHEQtGXjad/eIoJLwYPnWcDjWTBR+22XsdPC9BcB?=
 =?iso-8859-1?Q?2G2B8GG+WYfZrpUqtw1ixEdn7s7bXOqfG95Vk3vvXXCNH70b9TC2ZY6rx6?=
 =?iso-8859-1?Q?fgUZggTR4/0byFHTdSvsBY2MnEdXIDrylXNEPUmsUTtCE0KlYpsjqmZytH?=
 =?iso-8859-1?Q?zYtFtVm80kqGFqgwMYHSEW32z3mDjUsv/0hrwfOJsYBklOoZ2BHwvvO/BC?=
 =?iso-8859-1?Q?Iq/Q8irNqol2NHNgJdMpLtIRhgXJiT3vIVbn4ZLfmCz6AAly02KT7MB3TJ?=
 =?iso-8859-1?Q?rrS49nQkb1svQIK43yICgPct9aNFC104dp2LoxhifEaglerZRdYxiUp5AG?=
 =?iso-8859-1?Q?edaDx6KW6MEwXnLAg62W0WxOR/+rO3AGM0y2qsDJL6HrdM+/frc9mvuM1/?=
 =?iso-8859-1?Q?a7q+H0DvAwuXJuh/YCBXCPA3TKg/CB6Cq2pMG2AImrGFFar6MP1vU+JDWL?=
 =?iso-8859-1?Q?bs+aOiHENceS5sawvuO5wVKugTU5/GEmgcJH9GLxCl11HFu2OBH7zpjkUh?=
 =?iso-8859-1?Q?1ZGb1QxN5CW0clQCH68SpKmaVx2U5tCysj/styv/JYQGVDaroGLL8puyD0?=
 =?iso-8859-1?Q?oKtimr7cZepCYv+YR0/6dB4W06RDNMz9yGrNfJz9EVz2JWZfz6rfM21cjN?=
 =?iso-8859-1?Q?AC0eQoyF5KbiDCOVEM14lBWhXoBqkna24hASzbMsOYv2iW2V2WIbyX1EPj?=
 =?iso-8859-1?Q?pSqvJol2cso5+Th8DMp4R1HFLIAH9x/LR84tm21eSD6N7t?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1SPRMB0008.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f49ad3fd-24ac-43b4-2ac5-08df5ab54235
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 14:11:05.5509 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IFH3ITCL8VSQRzdaCsoZZpjxBZWwysyvLAuLenXYRizBnVVGnSY6bsAjmwx9zkbuaRuVU8YZ0iI4NC6UWpcoCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8513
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

On 12/15/26 14:57, Koenig, Christian wrote:
> On 12/15/26 14:37, Lazar, Lijo wrote:
>> On 15-Dec-26 6:54 PM, Milinkovic, Dusica wrote:
>>> The downside is that moving it touches more than I expected. Sashiko
>>> AI found more problems in v3, all on older ASICs: the UVD fence lives
>>> in VRAM, and the legacy DPM code waits for the fences of all rings
>>> during the reset suspend, which can now deadlock.
>
> That could deadlock before as well. Waiting for fences inside the reset
> handler is a massive NO-GO.

Understood, then I'll take that wait out of the reset path instead of
working around it.

>>> 1. Only resync the seq value after the reset. That would be a small
>>> change which fixes the IB test failure, although the fences would
>>> still be signaled early.
>
> Clear NAK from my side to that.
>
>>> 2. Keep this current approach and somehow handle the UVD and legacy
>>> DPM cases?
>
> That is the way to go. I think Timur could maybe help testing those
> older HW generations.
>
> Thanks for looking into that,
> Christian.

Thank you both for the quick feedback and for taking the time to
explain. I'll keep the current approach and prepare a new version which
also handles the UVD and legacy DPM cases.

Thanks,
Dusica
-----Original Message-----
From: Koenig, Christian <Christian.Koenig@amd.com>
Sent: Tuesday, December 15, 2026 2:57 PM
To: Lazar, Lijo <Lijo.Lazar@amd.com>; Milinkovic, Dusica <Dusica.Milinkovic=
@amd.com>; Deucher, Alexander <Alexander.Deucher@amd.com>; Timur Krist=F3f =
<timur.kristof@gmail.com>; Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the=
 engines are stopped

On 12/15/26 14:37, Lazar, Lijo wrote:
> On 15-Dec-26 6:54 PM, Milinkovic, Dusica wrote:
>> AMD General
>>
>>> Given that processes are not expected to continue or use stale
>>> buffers after the device reset, why not just resync the seq value
>>> (ex: with
>> amdgpu_fence_write) after a reset?
>>
>> That is what my first version did. But, Christian pointed out that the f=
ences can only be force signaled after the HW is stopped.
>> Signaling them early also signals the scheduler's finished fences, so
>> TTM and other waiters may free or reuse the memory of those jobs while t=
he engines which were not hung are still running. That doesn't depend on th=
e processes continuing after the reset, which is why this patch moves the f=
orce completion instead.
>>
>
> About the resync - what I mentioned is to do this during ip_resume for ri=
ngs of the only affected IPs. It's not affecting unaffected IPs during a re=
set. Also, no change to the existing force completion, moving it seems to b=
e creating too many other problems though the right thing to do is to force=
 them after HW unwind.
>
> For compute, expectation is no client is waiting on those unfinished ones=
. They would have already exited since a reset event is sent to them. I don=
't know about gfx or other IP related processes.
>
> Thanks,
> Lijo
>
>> The downside is that moving it touches more than I expected. Sashiko AI =
found more problems in v3, all on older ASICs: the UVD fence lives in VRAM,=
 and the legacy DPM code waits for the fences of all rings during the reset=
 suspend, which can now deadlock.

That could deadlock before as well. Waiting for fences inside the reset han=
dler is a massive NO-GO.

Fixing those properly needs more changes which I can't test.
>>
>> hi @Koenig, Christian, @Lazar, Lijo
>> I'd really appreciate your opinion on how to continue. I see a few optio=
ns:
>>
>> 1. Only resync the seq value after the reset. That would be a small chan=
ge which fixes the IB test failure, although the fences would still be sign=
aled early.

Clear NAK from my side to that.

>> 2. Keep this current approach and somehow handle the UVD and legacy DPM =
cases?

That is the way to go. I think Timur could maybe help testing those older H=
W generations.

Thanks for looking into that,
Christian.

>> 3. Maybe a combination: the resync first to fix the reset failure, and m=
oving the force completion later as a separate change?
>>
>> Thanks,
>> Dusica
>>
>> -----Original Message-----
>> From: Lazar, Lijo <Lijo.Lazar@amd.com>
>> Sent: Tuesday, December 15, 2026 12:53 PM
>> To: Milinkovic, Dusica <Dusica.Milinkovic@amd.com>; Koenig, Christian
>> <Christian.Koenig@amd.com>; Deucher, Alexander
>> <Alexander.Deucher@amd.com>; Timur Krist=F3f <timur.kristof@gmail.com>;
>> Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>
>> Cc: amd-gfx@lists.freedesktop.org
>> Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only
>> after the engines are stopped
>>
>>
>>
>> On 14-Dec-26 7:04 PM, Dusica Milinkovic wrote:
>>> [why]
>>> amdgpu_device_pre_asic_reset() force completes all HW fences before
>>> the engines are stopped. Engines which were not hung keep executing
>>> until the ASIC reset (bare metal) or until the FLR done by the host (SR=
-IOV).
>>> This has two consequences:
>>>
>>> - the fences are signaled while the engines can still access the
>>> memory of
>>>     those jobs, so it can be freed or reused while the GPU still uses i=
t.
>>> - the still running engines write an older seq over the force
>>> completed
>>>     one. After the reset the first submission emits a pipeline sync
>>> waiting
>>>     for sync_seq, which never arrives, the IB test times out and the
>>> reset
>>>     fails.
>>>
>>> The second one is seen on an SR-IOV VF where a compute ring hangs
>>> while a gfx workload is running: the IB test after the VF FLR fails
>>> with -ETIMEDOUT, accel_working stays false and the reset only
>>> succeeds on the retry.
>>>
>>> [how]
>>> Move the force completion into amdgpu_device_force_complete_fences()
>>> and call it only once the engines are stopped and before anything is
>>> reinitialized:
>>>
>>> - bare metal, reset handler: in amdgpu_reset_perform_reset() between
>>>     perform_reset and restore_hwcontext, since prepare_hwcontext
>>> doesn't
>>>     stop all engines.
>>> - bare metal, default method: in amdgpu_do_asic_reset() after the
>>> ASIC
>>>     reset and before amdgpu_device_reinit_after_reset().
>>> - SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.
>>>
>>> Stopping the engines clears sched.ready of some rings (KIQ, MES,
>>> VPE), so the rings are selected by fence_drv.initialized like
>>> amdgpu_fence_driver_hw_fini() does. That single loop over
>>> adev->rings also covers the MES and KIQ rings, so their separate loops =
are dropped.
>>>
>>> The UVD fence is in VRAM, which can't be accessed after a full ASIC
>>> reset until the ASIC is posted again. Skip it after a full reset in
>>> amdgpu_do_asic_reset(), amdgpu_uvd_resume() force completes it
>>> during the resume.
>>>
>>> amdgpu_dpm_compute_clocks() waits for the fences of all rings. It's
>>> called from the display and SI UVD/VCE suspend, which now runs
>>> before the fences are force completed, so skip that wait during a
>>> reset. It never waited for anything during a reset before, since all fe=
nces were already signaled.
>>>
>>> If the reset gives up (SR-IOV RMA, no FLR after the retries, or a
>>> failed bare metal reset) the fences are still force completed so
>>> that the waiters are released.
>>>
>>> v2: on bare metal force complete after the actual ASIC reset instead
>>> of
>>>       at the end of amdgpu_device_pre_asic_reset(). The mode2
>>>       prepare_hwcontext handlers don't stop all engines and a failed
>>>       amdgpu_device_ip_suspend() leaves them running.
>>> v3: don't touch the UVD fence in VRAM before the ASIC is posted
>>> again,
>>>       don't wait for the fences in amdgpu_dpm_compute_clocks()
>>> during a
>>>       reset.
>>>
>>> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
>>> ---
>>> Testing:
>>> - SR-IOV VF: compute queue hang while gfx workload is running.
>>> Without the
>>>     patch the IB test after the VF FLR fails with -ETIMEDOUT and the
>>> reset
>>>     only succeeds on the retry. With the patch the first reset
>>> succeeds
>>>     and FurMark can be started again.
>>> - Bare metal: mode2 reset (amdgpu.reset_method=3D3) triggered through
>>>     amdgpu_gpu_recover in debugfs while FurMark is running. Without
>>> the
>>>     patch the IB test after the reset fails, with the patch the
>>> reset
>>>     succeeds.
>>> - The v3 changes only affect ASICs with UVD or with legacy
>>> DPM/powerplay,
>>>     they are not tested.
>>>
>>> XGMI (Sashiko): when a hive node fails the ASIC reset, the flush
>>> loop in
>>> amdgpu_do_asic_reset() stops at that node and the fences of the
>>> other nodes are force completed while their reset work may still
>>> run. That's the "reset gave up" case, before this patch the fences
>>> were signaled even earlier, before anything was stopped. Flushing
>>> all reset works there isn't safe either: with BACO a node failing
>>> amdgpu_device_baco_enter() never reaches task_barrier_exit(), so the ot=
her workers never finish.
>>>
>>> UVD on SR-IOV (Sashiko): the UVD fence is still force completed
>>> right after the FLR in amdgpu_device_reset_sriov(). The VF reinit
>>> calls hw_init and not resume for UVD, so amdgpu_uvd_resume() doesn't
>>> run and skipping it there would leave the UVD fences unsignaled. The
>>> memory controller of a VF is owned by the host, which has already
>>> reinitialized it when the FLR completes, so VRAM should be
>>> accessible at that point. I haven't verified that, UVD with SR-IOV only=
 exists on Vega10 VFs.
>>>
>>
>> Given that processes are not expected to continue or use stale
>> buffers after the device reset, why not just resync the seq value
>> (ex: with
>> amdgpu_fence_write) after a reset?
>>
>> Thanks,
>> Lijo
>>
>>
>>>    drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 118
>>> ++++++++++++---------
>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
>>>    drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  15 ++-
>>>    4 files changed, 93 insertions(+), 54 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>>> b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>>> index 455505cf7762..3bc5df440b64 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>>> @@ -1044,6 +1044,10 @@ void
>>> amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
>>>    int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>>>                                 struct amdgpu_reset_context
>>> *reset_context);
>>>
>>> +void amdgpu_device_force_complete_fences(struct amdgpu_device
>>> +*adev,
>>> +                                      struct amdgpu_reset_context
>>> +*reset_context,
>>> +                                      bool skip_vram_fences);
>>> +
>>>    int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>>>                         struct amdgpu_reset_context *reset_context);
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> index 20245502ccfa..413f00add950 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> @@ -4971,6 +4971,53 @@ int amdgpu_device_resume(struct drm_device
>>> *dev, bool notify_clients)
>>>        return 0;
>>>    }
>>>
>>> +/**
>>> + * amdgpu_device_force_complete_fences - force complete all HW
>>> +fences for a reset
>>> + *
>>> + * @adev: amdgpu_device pointer
>>> + * @reset_context: amdgpu reset context pointer
>>> + * @skip_vram_fences: skip the rings with the fence in VRAM (UVD)
>>> + *
>>> + * Must only be called once the engines are stopped. Signaling a
>>> +fence while
>>> + * the engine is still executing lets the memory it uses be freed
>>> +or reused,
>>> + * and the engine can still write an older seq over the force complete=
d one.
>>> + *
>>> + * Stopping the engines clears sched.ready of some rings (KIQ, MES,
>>> +VPE...), so
>>> + * select them by fence driver like amdgpu_fence_driver_hw_fini()
>>> +does. This
>>> + * also covers the MES and KIQ rings, which have no drm scheduler
>>> +but use the
>>> + * fence for polling.
>>> + *
>>> + * After a full ASIC reset VRAM can't be accessed before the ASIC
>>> +is posted
>>> + * again, so @skip_vram_fences must be set there.
>>> +amdgpu_uvd_resume() then
>>> + * force completes the UVD fence once VRAM is accessible.
>>> + */
>>> +void amdgpu_device_force_complete_fences(struct amdgpu_device
>>> +*adev,
>>> +                                      struct amdgpu_reset_context
>>> +*reset_context,
>>> +                                      bool skip_vram_fences) {
>>> +     struct dma_fence *fence =3D NULL;
>>> +     int i;
>>> +
>>> +     if (reset_context->reset_req_dev =3D=3D adev &&
>>> +reset_context->job)
>>> +             fence =3D &reset_context->job->hw_fence->base;
>>> +
>>> +     amdgpu_fence_driver_isr_toggle(adev, true);
>>> +
>>> +     for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
>>> +             struct amdgpu_ring *ring =3D adev->rings[i];
>>> +
>>> +             if (!ring || !ring->fence_drv.initialized)
>>> +                     continue;
>>> +
>>> +             if (skip_vram_fences && ring->funcs->type =3D=3D
>>> +AMDGPU_RING_TYPE_UVD)
>>> +                     continue;
>>> +
>>> +             amdgpu_fence_driver_force_completion(ring, fence);
>>> +     }
>>> +
>>> +     amdgpu_fence_driver_isr_toggle(adev, false); }
>>> +
>>>    /**
>>>     * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
>>>     *
>>> @@ -4998,6 +5045,9 @@ static int amdgpu_device_reset_sriov(struct
>>> amdgpu_device *adev,
>>>        if (r)
>>>                return r;
>>>
>>> +     /* the VF engines only stop with the FLR done by the host */
>>> +     amdgpu_device_force_complete_fences(adev, reset_context,
>>> +false);
>>> +
>>>        amdgpu_ras_clear_err_state(adev);
>>>        amdgpu_irq_gpu_reset_resume_helper(adev);
>>>
>>> @@ -5254,62 +5304,14 @@ int amdgpu_device_link_reset(struct
>>> amdgpu_device *adev)
>>>    int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>>>                                 struct amdgpu_reset_context
>>> *reset_context)
>>>    {
>>> -     struct amdgpu_job *job =3D NULL;
>>> -     struct dma_fence *fence =3D NULL;
>>>        struct amdgpu_device *tmp_adev =3D
>>> reset_context->reset_req_dev;
>>>        bool need_full_reset =3D
>>>                test_bit(AMDGPU_NEED_FULL_RESET,
>>> &reset_context->flags);
>>>        int i, r;
>>>
>>> -     if (reset_context->reset_req_dev =3D=3D adev)
>>> -             job =3D reset_context->job;
>>> -
>>>        if (amdgpu_sriov_vf(adev))
>>>                amdgpu_virt_pre_reset(adev);
>>>
>>> -     amdgpu_fence_driver_isr_toggle(adev, true);
>>> -
>>> -     if (job)
>>> -             fence =3D &job->hw_fence->base;
>>> -
>>> -     /* block all schedulers and reset given job's ring */
>>> -     for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
>>> -             struct amdgpu_ring *ring =3D adev->rings[i];
>>> -
>>> -             if (!amdgpu_ring_sched_ready(ring))
>>> -                     continue;
>>> -
>>> -             /* after all hw jobs are reset, hw fence is
>>> meaningless, so force_completion */
>>> -             amdgpu_fence_driver_force_completion(ring, fence);
>>> -     }
>>> -
>>> -     /*
>>> -      * MES scheduler rings have no drm scheduler, so they are
>>> missed by the
>>> -      * loop above. Realign their polling fence too (one per XCC),
>>> otherwise the
>>> -      * first post-reset submission polls forever on a stale seq.
>>> sched.ready is
>>> -      * only set while the driver owns the ring.
>>> -      */
>>> -     for (i =3D 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
>>> -             struct amdgpu_ring *mes_ring =3D &adev->mes.ring[i];
>>> -
>>> -             if (mes_ring->fence_drv.initialized &&
>>> mes_ring->sched.ready)
>>> -                     amdgpu_fence_driver_force_completion(mes_ring,
>>> fence);
>>> -     }
>>> -
>>> -     /*
>>> -      * KIQ rings are polling-fence/no_scheduler like MES, so
>>> realign their
>>> -      * fence too (one ring per XCC), otherwise the first
>>> post-reset KIQ
>>> -      * submission polls forever on a stale seq.
>>> -      */
>>> -     for (i =3D 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
>>> -             struct amdgpu_ring *kiq_ring =3D &adev->gfx.kiq[i].ring;
>>> -
>>> -             if (kiq_ring->fence_drv.initialized &&
>>> kiq_ring->sched.ready)
>>> -                     amdgpu_fence_driver_force_completion(kiq_ring,
>>> fence);
>>> -     }
>>> -
>>> -     amdgpu_fence_driver_isr_toggle(adev, false);
>>> -
>>>        r =3D amdgpu_reset_prepare_hwcontext(adev, reset_context);
>>>        /* If reset handler not implemented, continue; otherwise
>>> return */
>>>        if (r =3D=3D -EOPNOTSUPP)
>>> @@ -5547,6 +5549,10 @@ int amdgpu_do_asic_reset(struct list_head
>>> *device_list_handle,
>>>                }
>>>        }
>>>
>>> +     list_for_each_entry(tmp_adev, device_list_handle, reset_list)
>>> +             amdgpu_device_force_complete_fences(tmp_adev,
>>> +reset_context,
>>> +                                                 need_full_reset);
>>> +
>>>        if (!r && amdgpu_ras_intr_triggered()) {
>>>                list_for_each_entry(tmp_adev, device_list_handle,
>>> reset_list) {
>>>                        amdgpu_ras_reset_error_count(tmp_adev,
>>> @@ -5820,8 +5826,10 @@ static int amdgpu_device_asic_reset(struct
>>> amdgpu_device *adev,
>>>        if (amdgpu_sriov_vf(adev)) {
>>>
>>>                /* Bail out of reset early */
>>> -             if (amdgpu_ras_is_rma(adev))
>>> +             if (amdgpu_ras_is_rma(adev)) {
>>> +                     amdgpu_device_force_complete_fences(adev,
>>> +reset_context, false);
>>>                        return -ENODEV;
>>> +             }
>>>
>>>                if (amdgpu_ras_get_fed_status(adev) ||
>>> amdgpu_virt_rcvd_ras_interrupt(adev)) {
>>>                        dev_dbg(adev->dev, "Detected RAS error, wait
>>> for FLR completion\n"); @@ -5834,12 +5842,22 @@ static int
>>> amdgpu_device_asic_reset(struct amdgpu_device *adev,
>>>                        amdgpu_virt_release_full_gpu(adev, true);
>>>                        goto retry;
>>>                }
>>> -             if (r)
>>> +             if (r) {
>>> +                     /* the FLR may have never happened, still
>>> +release the waiters */
>>> +                     amdgpu_device_force_complete_fences(adev,
>>> +reset_context, false);
>>>                        adev->asic_reset_res =3D r;
>>> +             }
>>>        } else {
>>>                r =3D amdgpu_do_asic_reset(device_list, reset_context);
>>>                if (r && r =3D=3D -EAGAIN)
>>>                        goto retry;
>>> +             if (r) {
>>> +                     /* the ASIC may have never been reset, still
>>> +release the waiters */
>>> +                     list_for_each_entry(tmp_adev, device_list,
>>> +reset_list)
>>> +
>>> +amdgpu_device_force_complete_fences(tmp_adev,
>>> +
>>> +reset_context,
>>> +
>>> +false);
>>> +             }
>>>        }
>>>
>>>        list_for_each_entry(tmp_adev, device_list, reset_list) { diff
>>> --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>>> index 8b8cd8f905e1..85960b49abc1 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>>> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct
>>> amdgpu_device *adev,
>>>    {
>>>        int ret;
>>>        struct amdgpu_reset_handler *reset_handler =3D NULL;
>>> +     struct amdgpu_device *tmp_adev;
>>>
>>>        if (adev->reset_cntl)
>>>                reset_handler =3D adev->reset_cntl->get_reset_handler(
>>> @@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct
>>> amdgpu_device *adev,
>>>        if (ret)
>>>                return ret;
>>>
>>> +     /* prepare_hwcontext doesn't stop all engines, only the reset
>>> +does */
>>> +     if (reset_context->method !=3D AMD_RESET_METHOD_ON_INIT &&
>>> +         reset_context->reset_device_list) {
>>> +             list_for_each_entry(tmp_adev,
>>> +reset_context->reset_device_list,
>>> +                                 reset_list)
>>> +                     amdgpu_device_force_complete_fences(tmp_adev,
>>> +reset_context,
>>> +                                                         false);
>>> +     }
>>> +
>>>        return reset_handler->restore_hwcontext(adev->reset_cntl,
>>>                                                reset_context);
>>>    }
>>> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>>> b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>>> index 50ab2b690e7d..a563f88566bf 100644
>>> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>>> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>>> @@ -589,10 +589,17 @@ void amdgpu_dpm_compute_clocks(struct
>>> amdgpu_device *adev)
>>>        if (adev->mode_info.num_crtc)
>>>                amdgpu_display_bandwidth_update(adev);
>>>
>>> -     for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
>>> -             struct amdgpu_ring *ring =3D adev->rings[i];
>>> -             if (ring && ring->sched.ready)
>>> -                     amdgpu_fence_wait_empty(ring);
>>> +     /*
>>> +      * During a reset the fences of a hung ring are only force
>>> +completed
>>> +      * after the ASIC reset, waiting for them here would never return=
.
>>> +      */
>>> +     if (!amdgpu_in_reset(adev)) {
>>> +             for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
>>> +                     struct amdgpu_ring *ring =3D adev->rings[i];
>>> +
>>> +                     if (ring && ring->sched.ready)
>>> +                             amdgpu_fence_wait_empty(ring);
>>> +             }
>>>        }
>>>
>>>        mutex_lock(&adev->pm.mutex);
>>
>

