Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326CE606A32D
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 02:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YNifRYIt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FoJ8aHFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=YNifRYItPKnF8G
	LnNQpYo4szz81buukL7OXKdBw03hW2TrRXg1BbmbVrSmzJMgFRyknaoK0yxD/FaPj0RCHvcl0C5HB
	Am+YaDVSQGRN8Kb9eVORxlcge2xn9MToJ4UUeKaY8Z6J3SMa+krWxM+qGoMVPfB/qcsxKLVkgFMh7
	5I5nTryfUMd8VX4/KrWA3mAlcFCgfaHe0HQma12BGIkXbdMxka12HJxkIbHaSP2ULh+9R+Aen/dr5
	tKCcu7U1dsi1X+zQi1qe0pS1qzYtNb9gEC8M4mS/FShPc7N0FteylXvJNVI8NgRDlN8M8p037hCpi
	xgWwPhb6m0Kmp1MhnGbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejsi-00000003upq-0TFq;
	Sat, 19 Dec 2026 02:09:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejsR-00000003uoP-2Ib6
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 02:08:52 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQiKw4053109
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:08:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=QreJOpebm3SwmHMC
	p1twLO0ofZdn7QiFg1ur63WaTq78wDczOg/fCUEC8UnfC0QqJA20GfMaxY1wecZ1
	3LIeIsezRKo6CdcO4b030eUp2KmsIZdr3qWVTMLsfjAEyQbAxxle0Xs/rXq/BgYX
	8lwbgAHTqMzHfao8ORevYhohiWi6DzeQwQrsU8ny6ieMowhnB8XAOwfVKrDihcYs
	a1Z/d9BI3oVleps9bv12dDwM0DX+CmwZq1pM22QjpGkISa1tWHcc/omhweViJ5TM
	iOHk7OCeXr43w59QWDfaFSezMazp5gBW7sOUNKFaQXkXUgZD360v6OWxVIrz2nyj
	4XjMgw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rs1f6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sat, 19 Dec 2026 02:08:49 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso3449155eec.1
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646129; x=1798250929; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=FoJ8aHFSCqzTaLcbk+3ksFsliDtXH9HI/4bkQk0YV8ydWF4tE/vjw2Jldr4X0/h74Z
         LgWHtgvKudkxSPNR5f2Noy3ICng27YY7CA7OmGumqD+rlQwKSoEzNXKE9wnZT5bnU4MW
         +oL4V3PXvlNMTy3EJFE4Dqr++XGQQksPZoEXi+55H+4ZLy+D9L6Lfkzbu/fNJn1dteNZ
         M77W0iHMwSBd5iZBkKb+0LxomnTWqs96rgAci4v5UXtxNZRIJo4zrrqnnz4AMXXo0u9E
         bawvJdmVWaz6BEd/sV47DKPDj/GyBHDRIJ/lZUy9xYOLCKZSNF9voorY+U3hrVbe8aVb
         oNsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646129; x=1798250929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=1yP+sid/0EClVAkKf4WBjkN6XlcKzInw2SestcTt8nrgC1ATp3RJVLC92SduRBUp+5
         1Hky5vqKxvrwo8cPJU/R6BNjOB4p3SsjDsW1zMgDPKlAQtNPxmM5XmIlzKF4ULPGgMUn
         lvd+LP4aK/o9YMopSe3icwivycq0k/bp1dehp5XaWwqAD8Z8lI2PxeKUYIKoic1VHaYf
         pFpqbenKwq+a2E1Bvn0ojPsdFNZsM3bPfBCueG8vaUjXYkkHtwGWGDvHOxTA0ERkW+aG
         Db8P570xGJ/kYpbYLhaPb5fG6dbrBysmzHD+0Nt6y3XZVS6X0JvJKbtPBymsZatDXsE+
         EhQQ==
X-Forwarded-Encrypted: i=1; AL+hErGDYWNF7iMqad83DIWxbUj7i7gMRQVp8K1fdzqxP3yR2/d3ctHmmf2fEaBjaHQk5isKh6xVaX8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEmrq6jw6vMAXv91f9Q6SFzU9gRBVvZ5vEmFCRNAhClBclxbnlK
	yRrSn+nn8bkoGSM0H+hc9l28pTncss3zcl4o4UGmZDlk9kCY1db1gtKqjfRHnk5USec+reZN97g
	L4xdom3rYcmR4PC/V+buqejWS6IsbezJTno1RB4mn6yl9wswgx2v0hGRlef/S9PED7qmDJlIy
X-Gm-Gg: AZFdTZcEliTlo9ZQKxJsyMwyZacpBUlgxbn50F3SL6fzEQhaB0puQ3RU6l8rPI4KmWT
	Q8Q9VtRybm9KsaRso8Pkc4X0xlR3IzBlKeu4l5trbbBuomlaY8u2/bwwL/hefk1uACUK03yuERa
	kts6I7b9r4nnkhrPz8wN23gusBZAJT49HhHMHJ6jU9uCD+c4k/O3VapI7Zocb7wSBz2fkfXAHqj
	Xo90uie9E8hIJ6Ehzk1/Uub3ZXFP/cRGXxWRHJVIRejHV0gWK9YvEuZGmTl0/fSIkfoEDeQlD7d
	YiDRLppPqpxOqhMOAOyn2GGw3Qk+UtRqkjBoLljKE8bOODFmVh/2623DO0z13U4LOZFtwp4FPeS
	QJpEYA64g9s8uCo1V4BURRQZMSEI95Y2Jx+iCnmRg9iM6XFgCi5LkiRcqbXmEcON3Nl7mQIUhP/
	CrJKPMS3R8Ttb3e8p2XQ==
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200284eec.9.1797646128569;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200246eec.9.1797646128074;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm1156287eec.3.2026.12.18.18.08.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <f5673cc3-dd96-4bc4-a0ba-99a63e84fdb0@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:38:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 6/7] wifi: ath12k: Add support for MHI bandwidth
 scaling
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        qiang.yu@oss.qualcomm.com
References: <20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com>
 <20261119-bwscale-v6-6-9a9a715fcb46@oss.qualcomm.com>
 <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: AEevhAJa_pKnYInlEWEYE7AUSJA02blf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX7P0iKhIfIyfd
 wa0AGZqMI9AU56ebkJ8HBxUsSYgJ/1R64Zax7LS7n2Gfb38Jn27oHG1R3Ftj9JEDatU4RzWZ98W
 JQz6M5ivrxFejxZVZw11iMZshnd7diL4xKltnZ8LeetZtiXIFTwmUZfRzcuV9E5Zh4jEMgsC8M6
 dsqDj46t4A9bVBHwbmdWJ+dVyJeCfnZ1IaaWQ3q2DCrgoBg0y2iwt/lV0J84L7eTkWVSymah1YI
 sTIcLBCB23c1G19fk7gh5DI0E1tlvDUWqoU9uOlhXnI6PbjkkPphveEwo6k+84AzqcvUxIrDrI6
 GLYh1q1Sr8yZz2BrnDV9R/t0lGigKTuR1ktS9Owu7kt/TTUSKVlda9nFPZNqphtWDY9MHH9U8Yw
 48i7pdM84rKScIIPG/nqvG5LZrT6uaSHMzeGST7U1nVS1lgXtzzZ48muOQex11YOvjI2fHZ+lsn
 ha8DNlzx63XmqDsgFkg==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25e731 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=592zgw9_dL0iBQcN60QA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: AEevhAJa_pKnYInlEWEYE7AUSJA02blf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+yBHl3pSPtr6
 p4sKz6R0Kwqn0IUjn6DLiiBn0qBT9oIgk6cpNiYeJdTqfMCM7niUbq0cdeKuw2LFB2vmEpG2Nsc
 rQumOUhaeowVcBdLZChzWVdxaixfKBQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_180851_751587_B622C186 
X-CRM114-Status: UNSURE (   8.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/2026 9:02 PM, Konrad Dybcio wrote:
> On 11/19/26 1:56 PM, Krishna Chaitanya Chundru wrote:
>> Add support for MHI bandwidth scaling, which reduces power consumption
>> if WLAN operates with lower bandwidth. This is only enabled for WCN7850.
> Curiosity, not necessarily a blocker - do other ath12k chips also support
> it?
It supports, we didn't enable it because we didn't test them.

- Krishna Chaitanya.
> Konrad


