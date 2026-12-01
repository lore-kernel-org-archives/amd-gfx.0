Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8C3606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 23:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J3OZDfzr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34EDE10E055;
	Tue,  1 Dec 2026 23:36:56 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012052.outbound.protection.outlook.com [52.101.48.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DE0010E055
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 23:36:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n7Bu0o5To9Zs77HcxTWrvV7O02M2+6R0E0g/PXeekhSNq+5tpj9liaPmeLe4E2TFw2dKdfW3xVZUjR59wOzSuNjyW/qIQqxYdr1CwMDulVUlpMDXzdkZKi0hBbLnCUdnMO6Z9ssWkLl14qcAyVaae2mCMyG0H+88GT1XajJrrFHR559YKEGcNYHjxbgImJy3C1B3cljYNB0vIL34QkVW+bJi8ikvfi9PG/aoF1cuwOVLXd+p4YmeHfJFiYIYJUbFeGxar70ZLxcywdc5jePDJHvKHNY2whMymrmuGn7NdZxxICdCRLl1kYZB4uqaSGGcIqIFi1uqGykn6cA1oUocvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2H2IAjTYUGHlaTlHOqNA35x/zUTDROZejWIpEO4xCQY=;
 b=NarONLc5se0YmbxDMcrdBIYIoyhSzp5VzuafhHH3WW3ufGy4WgNJT4W7DDfW+lWgMBsAPImDS62tZQ0go+j+DIK+fzN96iNDadC0oEwWXGXuPtR/TNoAMuzJSyvOmJdn6rx4F9d9IZ51stouSW25ZguTjC3MnAkArzCmMobh9NE04iIH/3a+X4HdAlI8JiUBVcnBZ1Tj5pVmdctin4N4uzS4w4U8zjOfeldlS9QVY8dkOZDsElnrjQWZIjD5GgSUtjn+bTNPNTWmoxQj3IeKkbRAzYJ/vEXhQv8rSN4Ar6YIb5BESLNwhQ63kSbFtfyCVouTeRZyuUuCwlkFPKhKuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2H2IAjTYUGHlaTlHOqNA35x/zUTDROZejWIpEO4xCQY=;
 b=J3OZDfzrTvMdv1jvj0wfvNWOCMeHXtaC5860u23iOD6LBQiQ2xO+itMz0Ono4ikCt9pOuZl1dRWrZm2e0Apm6H27/EHPvAcuI05frJCaYkFm5e9gnh5yDmO9jeNju9sLu7qC0ol8QhiVQcXOx21Zzm1C6hNqVA2YUgduQcyB7Ho=
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 (2603:10b6:610:704::16) by PH3PPF4D5BFDF6C.namprd12.prod.outlook.com
 (2603:10b6:518:3::205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:36:46 +0000
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2]) by CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2%7]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:36:46 +0000
From: "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>
To: "Huang, JinHuiEric" <JinHuiEric.Huang@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation
 across engines
Thread-Topic: [PATCH] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation
 across engines
Thread-Index: AQHdauG1hNM6r52KI0O1CVPf4uEQZrchc2UAgBpqgACAC1xYAIABwzGV
Date: Tue, 1 Dec 2026 23:36:46 +0000
Message-ID: <CH8PR12MB918461FAC2424AA37CA23EA1858C4D2@CH8PR12MB918461.namprd12.prod.outlook.com>
References: <20261102154823.20736-1-jinhuieric.huang@amd.com>
 <c1fa1903-0822-4a2e-85a0-12c0244569ed@amd.com>
 <eb4995f0-4c57-455b-b081-46446cf8bfc1@amd.com>
 <7f55a7a9-12c3-446f-b33f-c281aa40e5dd@amd.com>
In-Reply-To: <7f55a7a9-12c3-446f-b33f-c281aa40e5dd@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-01T23:36:46.987Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR12MB918461:EE_|PH3PPF4D5BFDF6C:EE_
x-ms-office365-filtering-correlation-id: 23002e78-48c5-4661-bad0-08df5003f6c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|261026121527099003|10067099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|38070700021|22082099003;
x-microsoft-antispam-message-info: J4TY+XkaRiIra2urXPsd9GIX7PIFGWPTL83JFrTlzSzslar8zV/oiF4ijOA8oQeE3hN70CHnrsbpfSZqqLtpyN703H22li4j12OfjuL8aHy4fpY7oFtocOu54RDLfJ9lF1kr2F0LB62BTojQlY5QIPo6zYA2vF8u7PnFbOlb0soQSrg1gNfpjqXwseQzMECH1MZP1cu7FsjP/uChTU2tpJDReziR/DwP595kAU5vOOGNSLaW+RQXcRs3FzRpjjNhrjVDGmnKPGT10BgLMGzKfBH49YszUm7UdyFcfv8ceX7ezGZOSlDusNaAB8ShzVCEd/NiBqV0FdWmXb8GBMOh2zsr4rehruaAWn5zLP+904gi//xkXaAJQHjxdczclJhq/PGjOc4s5NmNARFI4Zl3e3ufFCM65WFSwN69MbBK2ukNPiVsKPhtc0uo8LxrVdP6Hmc7DsD+KR6N+1ik88P0J/heuPSGQX4+HAN1Fsvij1FoGOvboJIXXGpvM/UEIiqh/RFYHWe6FJRdFUJLJ59Vf0kbxg846Ms9ModPhvBgYAe6rq/ca2RDMg+xXuWS34ipq9+Pa0XIs0vifVGMD54mLMzrhEPrVtyDzWy3R8sHQ5xOXSwBUul/8MBtiXyVYM377TIjaTK+tAwYwsk8q+Lgr3ytMw2BaZJkpeAJrgI0ttINB0HIDVi2ofHswpY2wIln7+FsYfSYNpwk1EwHGNZpuHMd/pwV6UAO1DQbnxGAt7I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH8PR12MB918461.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(261026121527099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(38070700021)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?SGBUUyp+JA2NEXuFl5EO+BvQdgbw9YXAPFvlN3XG3B42Y06bK4+SbFRPLV?=
 =?iso-8859-1?Q?xDeMQy5GHo8IemOdWHVXVNwX3pojVNAFleXyCHcbymf4HYhcaXrsIqh6ZM?=
 =?iso-8859-1?Q?zkVw6i1vt9o4nKn06icrcVufw64hIwvy8vXYZXXPVpuwnAoiV+mdYTAiwT?=
 =?iso-8859-1?Q?2Rs3wXGPNrPOQg/Z80hgELyWYq4sK4gV1ei3DPvJVjB9VlPXcNpOxJStRq?=
 =?iso-8859-1?Q?cnwdJ9x6qZ+jT5SjzdA/ObgAtxxQCBj1KA5VGQ0DqEG/4NTuRxXPq38wX2?=
 =?iso-8859-1?Q?cpKTVt7ZYew38/mStk6yCUPJYnZM27wjumyCRqrHEKCVVjCSwjpS/ZH4V/?=
 =?iso-8859-1?Q?dmgOoY28QKq7eTRRbqWPnp/7TcQAJ7aSs8Nj5nCQ/FKQI66+nicp3EPJxP?=
 =?iso-8859-1?Q?TrhLVtUzgeMIsfDoHU7xLYgGgdCHB7CexElW7yskP0I1ryAC1goehEvFn5?=
 =?iso-8859-1?Q?P1hEmZyfezjRJ2TVrHUYM5klpzErg3LJDoGIZi++HagWe9/xDpVwYx6tmG?=
 =?iso-8859-1?Q?kDot7XLETevxI+mqhVA8Yv3K0fGD57eE5Ws+nlqiD3VeH5CxfNbEfhPiqq?=
 =?iso-8859-1?Q?FWVc6Pc8LWZFKGj8NwyeNpMg8rxucQanSe3YYwOlGTpdHMN9N9QMkORud+?=
 =?iso-8859-1?Q?ScRdmNhK/VpxN7Pfd8GQK+j3S9Pizpyw47EefeQP2tP6OZu0KZ0kWHgjBa?=
 =?iso-8859-1?Q?0v3k7AxOlR4XD8KOw7G+YHsbGGaq5phn0wo4aFErzN4Seo7Zl1yJwgVtj9?=
 =?iso-8859-1?Q?6yjvZ2tN9r7KeT8g+fZlKftt3mezJEw4spHPfE6HPbWTEOjtkBgrULn2w2?=
 =?iso-8859-1?Q?QVXVecBR+GuS0UvM0EPjybrP5xTL0FhAWsb0xRwWvT6MuCXMTo/mdJQrUs?=
 =?iso-8859-1?Q?//mcm3DDJNu6mXRVAAGzF2GveNt2PDSgKR1pg7iWN6RWbsMqIuwkuGF/g8?=
 =?iso-8859-1?Q?gLWxDviQ9vYCVffbr2iE0/LJTwc8rc4aX3H9uGGOkWc+HFnru+CC/LDfLA?=
 =?iso-8859-1?Q?EG89YcfqzpEKUQozSK8wZZqICHv2qjOODcJDMgz2d9yXSQJUU7czAXbr3l?=
 =?iso-8859-1?Q?FSb21UIaCtNnB9bk6xikUNPrFaU3pJxxkqaXElD+vPcKrTzzA5qojonJKb?=
 =?iso-8859-1?Q?N+JwVoGJA4rZbPavmWGlQSSX1UG7j7b/Fa2YJhtF+jvKNAGsibhstFq95W?=
 =?iso-8859-1?Q?9BqswEG2DgzIQhJBAOrnjN1gJq5uxGD1mubSNJBepCHUDrF0oRgEvPv2Kh?=
 =?iso-8859-1?Q?RlkmxXGJRdpiIHcHebdZS7lsYasTicV/ujZv+cw507aY3Qf6WTHci59pJy?=
 =?iso-8859-1?Q?eHt4ei7jKTnQFXJNHdotqY7Ws8L1o/cnnVJ8YWMOO3YZaxNOmb+epOyzHJ?=
 =?iso-8859-1?Q?vjbSynFzyrHDUpzr0eIuBnM7OIgXtoTY85g5paKCgkccf7K5vX5Z+vbQLC?=
 =?iso-8859-1?Q?pHNyrNFl+ckscrlCCdzTu72r4qjXNOqLMUS/KCqMZhQwuitJzXHmfyXVg/?=
 =?iso-8859-1?Q?uOBcqxtHc1gJT0heiVxZ32sTSn4Eagn7BfEMzL7rpK3TUaDZQNTPxui5Jh?=
 =?iso-8859-1?Q?3I7VeD5L+EfowgtEklhno2UitMm7WN2qBCBtz4ZK9bSq5fYN04jS9j/J/y?=
 =?iso-8859-1?Q?9quSj2xUCdjNxfYu6E/dFsw2TWb/0cZA9QBxj3MBQxZHLD8XvNPRDFAqk0?=
 =?iso-8859-1?Q?5ZeyHfjqTW16XAX8RjnZCFRJZkpqd38HfED/rYvKkA4DAC6p161EYd1doe?=
 =?iso-8859-1?Q?ZB+d+jS62cSpcImS8qLOdBTWQLZ7RqqCM/srXgxsiK5nPE?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR12MB918461.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23002e78-48c5-4661-bad0-08df5003f6c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:36:46.4625 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YQQ8JuvYIJn5FrjNxdZfnGKI3X/M5ThWf+iphWegzGa0N6LPdSgj9eGVfJY0TuJcGKHMhky0r9MMYRJxccX+Lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF4D5BFDF6C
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric,=0A=
=0A=
This looks mostly good. Only minor issues :=A0=0A=
 - Some ASICs have kfd->device_info.num_reserved_sdma_queues_per_engine =3D=
 2; set. On these ASICs the behaviour is different. Do you want to fix this=
 for consistency?=0A=
 - If this is not useful for devices that use MES, should we just disable i=
t?=0A=
=0A=
=0A=
Best Regards,=0A=
Harish=0A=
=0A=
=0A=
=0A=
=0A=
=0A=
________________________________________=0A=
From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> on behalf of Eric Hua=
ng <jinhuieric.huang@amd.com>=0A=
Sent: Monday, November 30, 2026 3:18 PM=0A=
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>=0A=
Subject: Re: [PATCH] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocati=
on across engines=0A=
=0A=
=0A=
Ping one more again.=0A=
=0A=
=0A=
=0A=
On 2026-11-23 09:49, Eric Huang wrote:=0A=
=0A=
> Ping ...=0A=
=0A=
>=0A=
=0A=
> On 2026-11-06 14:25, Eric Huang wrote:=0A=
=0A=
>> Ping.=0A=
=0A=
>>=0A=
=0A=
>> On 2026-11-02 10:48, Eric Huang wrote:=0A=
=0A=
>>> ROCr picks a P2P SDMA engine independently per process, so many=0A=
=0A=
>>> processes sharing a GPU can converge on the same engine while sibling=
=0A=
=0A=
>>> engines idle. Use the existing per-engine sdma_bitmap/xgmi_sdma_bitmap=
=0A=
=0A=
>>> occupancy, already tracked across all processes, to redirect queue=0A=
=0A=
>>> creation to a less contended sibling engine when the requested one is=
=0A=
=0A=
>>> shared with another process or full. Prefers (in order): a fully idle=
=0A=
=0A=
>>> sibling, a sibling used only by this process, the requested engine if=
=0A=
=0A=
>>> it still has room, then any sibling with room.=0A=
=0A=
>>>=0A=
=0A=
>>> No uAPI change: KFD never reports the allocated sdma_engine_id back to=
=0A=
=0A=
>>> userspace, so this redirect is fully transparent to existing callers.=
=0A=
=0A=
>>>=0A=
=0A=
>>> Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>=0A=
=0A=
>>> ---=0A=
=0A=
>>> =A0 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 147=0A=
=0A=
>>> +++++++++++++++++-=0A=
=0A=
>>> =A0 1 file changed, 140 insertions(+), 7 deletions(-)=0A=
=0A=
>>>=0A=
=0A=
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
>>> b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
>>> index 7b2f6636ae0f..c8db35952e4b 100644=0A=
=0A=
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c=0A=
=0A=
>>> @@ -70,7 +70,8 @@ static inline void deallocate_hqd(struct=0A=
=0A=
>>> device_queue_manager *dqm,=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct queue *q);=
=0A=
=0A=
>>> =A0 static int allocate_hqd(struct device_queue_manager *dqm, struct=0A=
=0A=
>>> queue *q);=0A=
=0A=
>>> =A0 static int allocate_sdma_queue(struct device_queue_manager *dqm,=0A=
=0A=
>>> -=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct queue *q, const u=
int32_t *restore_sdma_id);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct queue *q, struct =
qcm_process_device *qpd,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 const uint32_t *restore_=
sdma_id);=0A=
=0A=
>>> =A0 =A0 static int reset_queues_on_hws_hang(struct device_queue_manager=
=0A=
=0A=
>>> *dqm, bool is_sdma);=0A=
=0A=
>>> =A0 static struct queue *find_queue_by_doorbell_offset(struct=0A=
=0A=
>>> device_queue_manager *dqm,=0A=
=0A=
>>> @@ -807,7 +808,7 @@ static int create_queue_nocpsch(struct=0A=
=0A=
>>> device_queue_manager *dqm,=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->pipe, q->queue);=0A=
=0A=
>>> =A0=A0=A0=A0=A0 } else if (q->properties.type =3D=3D KFD_QUEUE_TYPE_SDM=
A ||=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D=3D KFD_QUEUE_TYPE_SD=
MA_XGMI) {=0A=
=0A=
>>> -=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(dqm, q, qd ? &qd-=
>sdma_id :=0A=
=0A=
>>> NULL);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(dqm, q, qpd, qd ?=
 &qd->sdma_id=0A=
=0A=
>>> : NULL);=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 if (retval)=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto deallocate_vmid;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm->asic_ops.init_sdma_vm(dqm, q, qpd);=0A=
=0A=
>>> @@ -1923,8 +1924,125 @@ static int stop_nocpsch(struct=0A=
=0A=
>>> device_queue_manager *dqm)=0A=
=0A=
>>> =A0=A0=A0=A0=A0 return 0;=0A=
=0A=
>>> =A0 }=0A=
=0A=
>>> =A0 +/*=0A=
=0A=
>>> + * Count how many of one physical SDMA engine's queue slots are=0A=
=0A=
>>> already=0A=
=0A=
>>> + * claimed by a queue, by any process sharing this device.=0A=
=0A=
>>> Per-engine slots=0A=
=0A=
>>> + * are interleaved in the bitmap with a stride of num_engines, i.e.=0A=
=0A=
>>> engine=0A=
=0A=
>>> + * "engine" owns bits {engine, engine + num_engines, engine +=0A=
=0A=
>>> 2*num_engines, ...}.=0A=
=0A=
>>> + */=0A=
=0A=
>>> +static uint32_t sdma_engine_busy_slots(unsigned long *bitmap,=0A=
=0A=
>>> uint32_t num_engines,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t num=
_queues, uint32_t engine)=0A=
=0A=
>>> +{=0A=
=0A=
>>> +=A0=A0=A0 uint32_t slot, busy =3D 0;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 for (slot =3D engine; slot < num_queues; slot +=3D num_engin=
es)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (!test_bit(slot, bitmap))=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 busy++;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 return busy;=0A=
=0A=
>>> +}=0A=
=0A=
>>> +=0A=
=0A=
>>> +/*=0A=
=0A=
>>> + * Count how many of this engine's busy slots (per=0A=
=0A=
>>> sdma_engine_busy_slots())=0A=
=0A=
>>> + * are already owned by the calling process itself, by walking its own=
=0A=
=0A=
>>> + * (typically short) queue list rather than every queue on the device.=
=0A=
=0A=
>>> + */=0A=
=0A=
>>> +static uint32_t sdma_engine_own_slots(struct qcm_process_device=0A=
=0A=
>>> *qpd, uint32_t num_engines,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 boo=
l is_xgmi, uint32_t engine)=0A=
=0A=
>>> +{=0A=
=0A=
>>> +=A0=A0=A0 struct queue *cur;=0A=
=0A=
>>> +=A0=A0=A0 uint32_t count =3D 0;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 list_for_each_entry(cur, &qpd->queues_list, list) {=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 bool cur_is_xgmi =3D cur->properties.type =3D=3D=
=0A=
=0A=
>>> KFD_QUEUE_TYPE_SDMA_XGMI;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (cur->properties.type !=3D KFD_QUEUE_TYPE_SDM=
A &&=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cur->properties.type !=3D KFD_QUEUE_=
TYPE_SDMA_XGMI)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continue;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (cur_is_xgmi !=3D is_xgmi)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continue;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if ((cur->sdma_id % num_engines) =3D=3D engine)=
=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 count++;=0A=
=0A=
>>> +=A0=A0=A0 }=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 return count;=0A=
=0A=
>>> +}=0A=
=0A=
>>> +=0A=
=0A=
>>> +/*=0A=
=0A=
>>> + * KFD_QUEUE_TYPE_SDMA_BY_ENG_ID callers (ROCr in particular)=0A=
=0A=
>>> always ask for=0A=
=0A=
>>> + * one concrete engine id, picked with no visibility into what other=
=0A=
=0A=
>>> + * processes sharing this GPU have already claimed. When several=0A=
=0A=
>>> independent=0A=
=0A=
>>> + * processes make the same locally-reasonable choice -- e.g. each=0A=
=0A=
>>> one's=0A=
=0A=
>>> + * round-robin or recommended-engine logic lands on "the first XGMI=0A=
=0A=
>>> peer I=0A=
=0A=
>>> + * ever talked to" -- they collide on one physical SDMA engine=0A=
=0A=
>>> while sibling=0A=
=0A=
>>> + * engines sit completely idle, splitting that one engine's=0A=
=0A=
>>> bandwidth across=0A=
=0A=
>>> + * every colliding process instead of spreading the traffic out.=0A=
=0A=
>>> + *=0A=
=0A=
>>> + * dqm->sdma_bitmap / xgmi_sdma_bitmap already record per-engine slot=
=0A=
=0A=
>>> + * occupancy across every process on this device. Reuse that existing,=
=0A=
=0A=
>>> + * cross-process-shared state with redirecting preferred oder:=0A=
=0A=
>>> requested=0A=
=0A=
>>> + * engine not foreign-shared and still has room, a fully idle sibling,=
=0A=
=0A=
>>> + * a sibling used only by this process, the requested engine if it=0A=
=0A=
>>> still=0A=
=0A=
>>> + * has room, then any sibling with room.=0A=
=0A=
>>> + */=0A=
=0A=
>>> +static uint32_t pick_sdma_engine(struct qcm_process_device *qpd,=0A=
=0A=
>>> unsigned long *bitmap,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t num_engin=
es, uint32_t num_queues, bool=0A=
=0A=
>>> is_xgmi,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 uint32_t requested=
_engine)=0A=
=0A=
>>> +{=0A=
=0A=
>>> +=A0=A0=A0 uint32_t eng, busy, own, slots_per_engine =3D num_queues /=
=0A=
=0A=
>>> num_engines;=0A=
=0A=
>>> +=A0=A0=A0 bool requested_has_room;=0A=
=0A=
>>> +=A0=A0=A0 int fallback_own_eng =3D -1, fallback_any_eng =3D -1;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 busy =3D sdma_engine_busy_slots(bitmap, num_engines, num_que=
ues,=0A=
=0A=
>>> requested_engine);=0A=
=0A=
>>> +=A0=A0=A0 if (busy =3D=3D 0)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 return requested_engine;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 requested_has_room =3D busy < slots_per_engine;=0A=
=0A=
>>> +=A0=A0=A0 own =3D sdma_engine_own_slots(qpd, num_engines, is_xgmi,=0A=
=0A=
>>> requested_engine);=0A=
=0A=
>>> +=A0=A0=A0 if (own >=3D busy && requested_has_room)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 return requested_engine;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 /*=0A=
=0A=
>>> +=A0=A0=A0=A0 * Single pass over sibling engines: return an idle one=0A=
=0A=
>>> immediately.=0A=
=0A=
>>> +=A0=A0=A0=A0 * Otherwise remember the first sibling with room, split i=
nto a=0A=
=0A=
>>> +=A0=A0=A0=A0 * same-process-only candidate and a general one, so a fal=
lback=0A=
=0A=
>>> that=0A=
=0A=
>>> +=A0=A0=A0=A0 * is merely shared with ourselves outranks one shared wit=
h=0A=
=0A=
>>> another=0A=
=0A=
>>> +=A0=A0=A0=A0 * process.=0A=
=0A=
>>> +=A0=A0=A0=A0 */=0A=
=0A=
>>> +=A0=A0=A0 for (eng =3D 0; eng < num_engines; eng++) {=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 uint32_t eng_busy, eng_own;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (eng =3D=3D requested_engine)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continue;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 eng_busy =3D sdma_engine_busy_slots(bitmap, num_=
engines,=0A=
=0A=
>>> num_queues, eng);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (eng_busy =3D=3D 0)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return eng;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (eng_busy >=3D slots_per_engine)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continue;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (fallback_any_eng < 0)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fallback_any_eng =3D eng;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (fallback_own_eng < 0) {=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 eng_own =3D sdma_engine_own_slots(qp=
d, num_engines,=0A=
=0A=
>>> is_xgmi, eng);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (eng_own >=3D eng_busy)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fallback_own_eng =3D eng=
;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
>>> +=A0=A0=A0 }=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 if (fallback_own_eng >=3D 0)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 return (uint32_t)fallback_own_eng;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 if (requested_has_room)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 return requested_engine;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0 return fallback_any_eng >=3D 0 ? (uint32_t)fallback_any_eng =
:=0A=
=0A=
>>> requested_engine;=0A=
=0A=
>>> +}=0A=
=0A=
>>> +=0A=
=0A=
>>> =A0 static int allocate_sdma_queue(struct device_queue_manager *dqm,=0A=
=0A=
>>> -=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct queue *q, const u=
int32_t *restore_sdma_id)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct queue *q, struct =
qcm_process_device *qpd,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 const uint32_t *restore_=
sdma_id)=0A=
=0A=
>>> =A0 {=0A=
=0A=
>>> =A0=A0=A0=A0=A0 struct device *dev =3D dqm->dev->adev->dev;=0A=
=0A=
>>> =A0=A0=A0=A0=A0 int bit;=0A=
=0A=
>>> @@ -1995,7 +2113,9 @@ static int allocate_sdma_queue(struct=0A=
=0A=
>>> device_queue_manager *dqm,=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 kfd_get_num_xgmi_sdma_engines(d=
qm->dev);=0A=
=0A=
>>> =A0=A0=A0=A0=A0 } else if (q->properties.type =3D=3D KFD_QUEUE_TYPE_SDM=
A_BY_ENG_ID) {=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 int i, num_queues, num_engines, eng_offset =
=3D 0, start_engine;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 uint32_t requested_engine;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 bool free_bit_found =3D false, is_xgmi =3D =
false;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 unsigned long *engine_bitmap;=0A=
=0A=
>>> =A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0 if (q->properties.sdma_engine_id <=0A=
=0A=
>>> kfd_get_num_sdma_engines(dqm->dev)) {=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 num_queues =3D get_num_sdma_que=
ues(dqm);=0A=
=0A=
>>> @@ -2008,16 +2128,29 @@ static int allocate_sdma_queue(struct=0A=
=0A=
>>> device_queue_manager *dqm,=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D KFD_QUEU=
E_TYPE_SDMA_XGMI;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 is_xgmi =3D true;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 engine_bitmap =3D is_xgmi ? dqm->xgmi_sdma_bitma=
p :=0A=
=0A=
>>> dqm->sdma_bitmap;=0A=
=0A=
>>> +=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 /*=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0 * Treat the caller's engine id as a preferenc=
e, not a=0A=
=0A=
>>> mandate:=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0 * redirect onto an idle sibling engine if the=
 requested=0A=
=0A=
>>> one is=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0 * already shared by another queue. See pick_s=
dma_engine().=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0 */=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 requested_engine =3D q->properties.sdma_engine_i=
d - eng_offset;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 start_engine =3D pick_sdma_engine(qpd, engine_bi=
tmap,=0A=
=0A=
>>> num_engines, num_queues,=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 =
is_xgmi, requested_engine);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 if (start_engine !=3D requested_engine)=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pr_debug("SDMA engine %u busy, redir=
ecting queue to=0A=
=0A=
>>> idle engine %u\n",=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 requested_engine + en=
g_offset, start_engine +=0A=
=0A=
>>> eng_offset);=0A=
=0A=
>>> =A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0 /* Scan available bit based on target e=
ngine ID. */=0A=
=0A=
>>> -=A0=A0=A0=A0=A0=A0=A0 start_engine =3D q->properties.sdma_engine_id - =
eng_offset;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 for (i =3D start_engine; i < num_queues; i =
+=3D num_engines) {=0A=
=0A=
>>> =A0 -=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!test_bit(i, is_xgmi ? dqm->=
xgmi_sdma_bitmap :=0A=
=0A=
>>> dqm->sdma_bitmap))=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!test_bit(i, engine_bitmap))=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 continue;=0A=
=0A=
>>> =A0 -=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 clear_bit(i, is_xgmi ? dqm->xgmi=
_sdma_bitmap :=0A=
=0A=
>>> dqm->sdma_bitmap);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 clear_bit(i, engine_bitmap);=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->sdma_id =3D i;=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.sdma_engine_id =3D sta=
rt_engine + eng_offset;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.sdma_queue_id =3D=
 q->sdma_id / num_engines;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 free_bit_found =3D true;=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 break;=0A=
=0A=
>>> @@ -2392,7 +2525,7 @@ static int create_queue_cpsch(struct=0A=
=0A=
>>> device_queue_manager *dqm, struct queue *q,=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D=3D KFD_QUEUE_TYPE_SD=
MA_XGMI ||=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 q->properties.type =3D=3D KFD_QUEUE_TYPE_SD=
MA_BY_ENG_ID) {=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm_lock(dqm);=0A=
=0A=
>>> -=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(dqm, q, qd ? &qd-=
>sdma_id :=0A=
=0A=
>>> NULL);=0A=
=0A=
>>> +=A0=A0=A0=A0=A0=A0=A0 retval =3D allocate_sdma_queue(dqm, q, qpd, qd ?=
 &qd->sdma_id=0A=
=0A=
>>> : NULL);=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 dqm_unlock(dqm);=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0 if (retval)=0A=
=0A=
>>> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto out;=0A=
=0A=
>>=0A=
=0A=
>=0A=
=0A=
=0A=
=0A=
