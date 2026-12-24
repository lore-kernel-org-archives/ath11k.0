Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17782606A31A
	for <ath11k@archiver.kernel.org>; Thu, 24 Dec 2026 01:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHo1r23M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZRuPrta;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmhFTVlt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=; b=mHo1r23Ml/tDkO
	MofihqKpMggV//TEiYx0AcCGb9QQQe2vdieU3bYTRJhLNq0hvmRGXydTHyhwyC9lvE7SALLGLwJVc
	4TBhWIy8Hb5qwHPasQzac9tgiC3jYI6saEY9WZsSX/Yev+LX5IG6UfVHKo6gUAVYxcBedct1j8yKd
	pwwnaPaFy9uSilOm5P4w+8DH0V8bDu3qe1Q1aiyAl7DMFUhyGT6fy/iJmuJ9uBed4uf1CwaCvIc7v
	BIQG6jdwUzGRgc9bvloP3I57nmtCvFAOXqAxEqF1Zr6SSlgVIe7rmxwUquD5GHG8Gchw0D1eSVBxN
	626ey6MSZLuVkGFHuJgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgY0U-0000000EJHv-2lx5;
	Thu, 24 Dec 2026 01:52:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgY0R-0000000EJHX-3GoS
	for ath11k@lists.infradead.org;
	Thu, 24 Dec 2026 01:52:37 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aWHh3213437
	for <ath11k@lists.infradead.org>; Thu, 24 Dec 2026 01:52:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=; b=JZRuPrtanQKDr9fZ
	FV3+vkN3Y+QgQ1/PyHBh/jG8116uLyNjPZ0Sbh9wVQObyCT8R+JQdWd3o+eMlz78
	ibmPPpBp2/DePb6p8pcmtFbVfkdKZh7Tkb28StjMJC4NIBLARd0vbelO8cdrweIq
	8fxZxfxLNAL6RAmOCWMkcSnupgqu50CqD7ezuM8FNPeecdR+riyLHSsngMXz8fSk
	a6gmnj1doW78ULrCDbicO9EJ3A4rZsq6uqRGjF4sQsLr2N3kLe8qkuOeW5JzV61F
	smreftgRDLTFs8sSZL8Sx5rJhnANKwBhkTN6lnJp5nHUp5o2zDPvKAymfqWS9jj1
	U/daBQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcsv8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 24 Dec 2026 01:52:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso2984189a91.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 17:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798077153; x=1798681953; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=;
        b=bmhFTVltIBWjwq7rtJ2ySEL9KypLiNw8+GbghuZ4APSBKkgCI9Yazcg7X8v/tQEcRA
         wVAvc0XQwibSHtrKObtuR3PdJ8V4JUWtoA0nrSXPZCuElr8lMab7Io/lfSFKCbsOnXlS
         30UZV93BvWFeN7SaB3PJ6k3ejSF6qjrE9Xu+jbTlulZ/umJWtG0je0QN/baJXFq31gmM
         ivySR031BpXU4vU//JD7JndTGgVCoRlbowqoXBmfTkxhwGB3gTNFdp2a6DB+oqvFwPjB
         7MIr2p7i1w2+mIu9MUst6fixhROp3CKWhctBLzcnKZWSEdAq5s5lUPItRvdgVn9uvOzG
         pNIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077153; x=1798681953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tgpm+VFiznDhgc2oHNYPim9DOeWnt0DBrlM1YlZzmhU=;
        b=VtUa+N9QbObsT0RnEKFT5qx5iEpZcMxZFfui8RdSOrPgZbfEjW+sFMJDXF3YT6ljcq
         ZWr6Dt5vnYWI8LzTsg0MpbGD/OKKfRzENz1k/MYrOdIu5YaWiQQ8qGtBxTKU1cpWors5
         Wy9FUwYAxnG4AG42lmMkFm0P/Zspi2ANbTSXM4EsnhWeu1RVjg4151S+3c3YMU2xHN5D
         /SVRymv4vgkWWc62ITuI7TeaGC+nB0s5+JzWm4JP6ceWNgTylOKtoa8DO2rQm/dnb9/E
         ZHGKVz3Oy+Gd8PYf0sAoHzdtMt0z2XI3u2TCrngfuEWML09lb3rwj5RvsYrhiMY+A8+m
         JQJw==
X-Forwarded-Encrypted: i=1; AL+hErHSuWD3LaATmRwCsnvgXRkfYB7Zo8CyiaF8iStO1cXw397vapH+ZAVBUAXJmvcBq/JfDf8HtG4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFax9gwstcY8i4GDdfHWWFKXdc2qgyOGNf9sEz7X8amFfzE43nG
	l3SIB1uAgj/XPdnxYg2FwIi9iAtLLRxC6COWgLliim6pB8nYa7PoyyQQd7J9lPU8bD1eeBd+Qrv
	KgQ94Xuya+Jmdsw5a7R9mZda6QwHkHItZfSEYXwviNg0D9DgmRJQnIllEMaQa2qqQ
X-Gm-Gg: AZFdTZfhubKW0a8xsZwyEsvKy9xVudpTkmiOfJ3Zj216Wqk0Tt/PeqpcJTML8iTLYuJ
	MDroY0Y3zVgO1ICAubEwNPSOak/NnnybwT4MmWeVM3iGrvq32qbplkNCnGeZMiwbYNh4A9qrx/m
	+DXj18R9i9qOvU1FBbjh2VEPVwQeH3Z9wgBPvdcnszwI7fU1A0DsYlfnN5PLm8T7hnflVlNVcjh
	6NZsez1VG0OzEabzDbdKMYS49pirz++Y3eO78Jnp6EZv5m9XVXy754qFFZJ5iYKfIUFLTk5esWW
	cjH+HznN6XKQBTAKjzPBHjlw/eZPNHzfF7tseRThpbQJSbs8cVw0RIRvHL2xIW5j/EAzR19EL3c
	ZzUl9ANXVPu95tniXcf3vJ9TJdPpKFU+kdWaueQwtLxv72rlawHhpLl7C70mqMEEHzoPt7q4TVV
	TyG2DlOBC2
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr6493926a91.37.1798077153470;
        Wed, 23 Dec 2026 17:52:33 -0800 (PST)
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr6493912a91.37.1798077152970;
        Wed, 23 Dec 2026 17:52:32 -0800 (PST)
Received: from [10.231.194.116] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm11984387b3a.4.2026.12.23.17.52.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 17:52:32 -0800 (PST)
Message-ID: <708f8136-5a65-41fc-96aa-d57c60a9b76a@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 09:52:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
 <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
 <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
 <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
Content-Language: en-US
From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
In-Reply-To: <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNyBTYWx0ZWRfX3izwZFdBy2Ff
 JUBGN9wWq8Y0zzjq8Be6l2r6lrsuIMoZQ8E3U6QoUJyH4rQJx4LRSPDTlkokTJ8Z4YD7GNpDgLC
 Lvvsk/XDvNXO98B8hoApUYhqpDXkmbI=
X-Proofpoint-ORIG-GUID: hXLWugUiWWpm8d_gt7Mg6bWQQeddF1Rs
X-Proofpoint-GUID: hXLWugUiWWpm8d_gt7Mg6bWQQeddF1Rs
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2c7ae2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=ZvhG3b_ojRcAPsNrEfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNyBTYWx0ZWRfX4P17TRW3Dm6Z
 lU3RkQgJdEFxYuQjkiuXJrEiCaHIvHyhyc3ujj4GeGzKv+hVpUwSf4L1Mp5lUYJagYOFk9awtHd
 2GG+3W5qKBuL7OXv1GoyZbH1UTkduHYoo7RjfuMdnftDBc5M7dr1a15aNYLQK58iNuuGcoX340g
 mQijtugLjuPxRafBw4NXV6r8YyQW5+tF1OheppvsQoFvNvtfylCBm0E1qQxgOFOeEN9I2ymMgSw
 nxkQc5qmX1gxTUuu66kbiQJhWZ1vUJCxmzSXcJbGSwbjp7RIZz+tqWtxJB3rLY5qYWYF7KFD9D4
 0+CfbzhG33JNlPI68227syR24gL246C0UZbT99hW0jmRF74WJ/Fmp/0O7FZoA13N73h8tVawEec
 8/1uRd+6gG2s5k3QQgkBSwVI/Vytup8NFuvxTvG++K15Zl5a6lMQtXVCMfKQXq8sbetN4+zzvex
 uflcNJm2dROq4xmDPsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240007
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_175236_099740_CBD99F71 
X-CRM114-Status: GOOD (  23.94  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/24/2026 3:38 AM, Andrei-Lucian Bogza wrote:
>> Your fw not from linux-firmware? Do you try
>> https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/ath11k/WCN6750/hw1.0/qcm6490?h=main ?
> 
> No, it's the one that ships on the phone. I tried the linux-firmware one
> today, but it doesn't load here:
> 
>    remoteproc remoteproc2: Booting fw image lf-test-wpss.mbn, size 7734064
>    qcom_q6v5_pas 8a00000.remoteproc: error -22 initializing firmware lf-test-wpss.mbn
>    remoteproc remoteproc2: can't start rproc wpss: -22
> 
> Probably because it isn't signed for this phone, so I'm stuck with
> WLAN.MSL.3.0-00417.
> 
>> Was supports_suspend enabled in this test? Did you verify that WPSS
>> actually entered suspend?
> 
> No, sorry, that comparison wasn't a good one. It was the driver without
> your patch,so ath11k did nothing at suspend and I didn't look at WPSS.
> 
> Good news though: your patch works here once I add the other SMP2P
> entries from the vendor DT to my smp2p-wpss node:
> 
> 	wlan-soc-wake-out {
> 		qcom,entry-name = "wlan_soc_wake";
> 		#qcom,smem-state-cells = <1>;
> 	};
> 
> 	wlan-soc-wake-in {
> 		qcom,entry-name = "wlan_soc_wake";
> 		interrupt-controller;
> 		#interrupt-cells = <2>;
> 	};
> 
> 	wlan-ep-power-save-out {
> 		qcom,entry-name = "wlan_ep_power_save";
> 		#qcom,smem-state-cells = <1>;
> 	};
> 
> Nothing uses them in the DT, they just have to be there. I haven't tried
> them one at a time, so I don't know which one the firmware wants.
> 
> With those and WoWLAN enabled I did 35 suspends over 5 boots. All of them
> resumed without ath11k errors and wifi stayed associated. Most were only
> a few seconds long because the modem keeps waking the phone up, the
> longest were 23, 47 and 62 seconds.
> 
> This time I also checked WPSS with qcom_stats, and it does go to sleep.
> In the 47 second suspend it was asleep for about 45 seconds. Without your
> patch its sleep count stayed at 0.
> 

Great! Thanks for the detailed testing and confirmation. You can send 
your Tested-by tag, I'll add it to the patch.

> So the crash I reported was my DT, not your patch. I also haven't seen
> the data stall from my first mail in these runs.
> 
> One more thing about my setup: I carry a small out-of-tree workaround for
> receiving broadcast frames on this phone. I need it without suspend too,
> so I don't think it matters for your patch.


