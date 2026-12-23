Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5705B606A68D
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WKLUQcrK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlG0d3ar;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZlaII7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Subject:Cc:To:From:Date:Message-ID:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=; b=WKLUQcrKRIFP8qTL5Fh1M8Rcjt
	Z8Sr4JIB7/k2NpI8lrrWP2IWCEZdP/4wzTqZi7n1QkWydd0POI/0/C5QMzQng5BLC3KHbunW/KA1O
	akXWvcrBS9KzT6XMW3d60GDjp23ZQf+ASH8vdDOkMARakPn0gxLj3y6H5dUqP/icpM53umJ6W1hlZ
	4AwAXnqN5QdT5bocknrD/ggsodutf9vj2f2aypmsjOSFy5u3b5XdyjfsO1l2ijaea30bOCcPz+i5J
	nyVzIDHJnQ8Yxw6pnPzfLmlwt7QAtOE1rQudWddJr+UXwDsm0wB+zJ1rLHmR1LpQgzPLaTykNyaAV
	ukK4LZWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGLO-0000000CeoX-0H9q;
	Wed, 23 Dec 2026 07:01:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGLK-0000000Cenm-22uO
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:00:59 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41m2u1116800
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=; b=Il
	G0d3ar3rWllOaLHBsD53VLCjLOUwLY1LhS0leKHACkC+fpBBgxMBKh1wc/AjNkrK
	x/Hy/zvopvIaPo1gQOOMlomOYpiyrKX723MSwysUxne1fhOFJadRFnaoaD2/p54H
	R5fzFs/hRR9e/qB7FZb7Getg9pkfg+VWI4vitTIuojK7Yq4a5Isy0INaJ9c7OSEJ
	PHwZ3qnKxGIjIeHW2qojZOf2tNn28dPiECT45UE94WDZqA027SKprkP5UYvcc9t0
	ei5e5wEPzw0br/60Z9mgM61x9/LGZ0b9clQpch492meWK431xKwnr3x8zQLPjt7R
	C/huCKfbLm85j4lEoawg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb2xks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:00:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso2193269a91.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009255; x=1798614055; darn=lists.infradead.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
        b=cZlaII7W9cyPiNCfrgEUgvxG5eaSkZp44rPxMq70PSrG4q5GCeBzhOBK1s+IpI8b2z
         sb274ccqQyDIrS/iz07e9CicIsKzmxGGyOWZjhjIZd2X+q2VLEnJSixKdjnMZ6/We3uX
         Adytwcaqg+60/7hp18jiFEOVnAP4lnHWpJGOaHK0Ax5rvBNIkkJZyP87DgsIF7nYlAwR
         TVa1vV2yxcAAqsocyEMVoocItw9J7J8WfECy79cgrlMte8XI5nJh6V7f0hWKa7DHr1Fl
         mVKuL6RpYbbzKX4P4yNVlakv0q0A2/+XAPpxo9E5e1RNYeVxFRc8GibV0wqbjVvcv+MO
         SKXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009255; x=1798614055;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
        b=T9Ahkle+2DEGdUV6sqGHCJBWI55vBNsREmMxVIqPplZGZ/2dKTMIdI1l+0zCCZoJVM
         pb5Nd4zP0Crmwug3M84JzlQ9Ek+Q8Wck9N4Qc1k4YuxJqcWTg53/GLrIhyTb82SHWXor
         kKuIlPdtSS+vbIBIvWOqfglXtqGlvHvQxg97A/T8iC33yDqkGtdubTfRoX35l4PEBF71
         vrNzqu0s8pwmIdd6DSWgS7eWcy3StUpQed/Ua8yuqDoneBS/RlhS3LqbJWXKg3JPAzZT
         m4ozcpl9YxSx/pnIwHjbCpKz1JG8PaW4PcunAqBMVjD3u7+sHJW9ZPAnhgdlfCel0Po2
         RYnw==
X-Forwarded-Encrypted: i=1; AL+hErG5w/FHOsBjos0W/UJPdRgL8CVaEAjU55dBPQemWoymojoslb/fyDQLQx/f3elCHOJdSDxVDZA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHgv+JNDZhRKn1Wj79Ggy6VCIiyelHyjjOZHW80PnsbGn7exzZs
	a0SI5T6FhFr9rDVcDNL0A4OEf3ZBrIxObsMo2lquwETURiT1h8BJrhKtGjK7qTun7H5pnyV10hg
	Wf2KTQLBUESZqJI9GpDiNW63YWdtT3mF1Bh45KEGrvljfC99dqQT7sVPRg2B38uBpaejVFc8D
X-Gm-Gg: AZFdTZeP5YYxLtqKFqQfnhCFMBCy2W9i0EnnIaBM7IL44EvWEPnphkPF0b/1LYDKK9P
	ka16AZW2Ph0y28D56MigzW31zASVD3gMofyoYcGdS3rsDoBWZ582cOPN96TYV/w75p2k9mKTgqu
	ASQdtoaehMEfX1YTH3LS/oYC8xphwoNyakf0gbzK+ne8jUSFFHgQ07RbQCCSMbyVw6O4oq6TUN6
	ep4eKuQfJv1kKlLLgdwwkDBYHx2Mnya88kEhNAgvl61s5i33ZOZhvuhrWpL+MnUBsv63oQoj9UJ
	eLug7oFYLZtEcX90aFRDoxFatLV25xvwqsXhefc3yuIqao7X7ZCBznU3Mo2apOnj0ysPg/tQgVX
	68ZvinnZeA8ZMoLOUMDhHDy1nsWz6nfmO9AUL+beuveEjSA==
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr3668030a91.44.1798009255371;
        Tue, 22 Dec 2026 23:00:55 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr3667987a91.44.1798009254659;
        Tue, 22 Dec 2026 23:00:54 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm4091304a91.11.2026.12.22.23.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:00:53 -0800 (PST)
Message-ID: <6b2b71a5.5afebdd5.260d3b.8136@mx.google.com>
Date: Tue, 22 Dec 2026 23:00:53 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
In-Reply-To: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
References: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
X-Proofpoint-GUID: cro3Okc6Yu_x5Tp12JIr3zPrOiZFCzlO
X-Proofpoint-ORIG-GUID: cro3Okc6Yu_x5Tp12JIr3zPrOiZFCzlO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX8OF2HYoTfUom
 QOkrdLsCkN8fuinPKCbzuqsN4yXTzF1k717oe4SCCPyLF/UETPgKo2vTZfy08jcAq9yTD9C8Yao
 /p5zpMDrNh3D4kGEaUAOVIU0Zfm3cIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX+1hvPfUT9HCB
 Ku67msr6YtGU0ktVBarAJ0gArAszqO7TByU3SJynnz+S9mmIC4cNT1s/FSeC9O/NHyGr5G3Lqqg
 HPqiSgYD/bxOdwOfyQ6+ivdkZyDHgvqmLwvkev1bWKaurlw9nNO/bw/mey+hQpQWdX7/xRsZ6fq
 HuTdBLHBCtMAyR5ugtdAnv/IULNONBgCNg/NxOuP+ZzD45a8moKnq1UiGHpjZdNxNiATtIzzrtn
 xqp4Eveq6m1/4E+ymbGBj3GComrJMbCQFzTSd6+leOnUkHLSLKxDdDIJ4xCVlBUpDNuC8wpw64w
 vmsAkuSo4qCFXOjtjE22lRx2MUb7TuVCq7vjzmbvbhjFk3gIutKCKGKB0Dslwt+QkWK49usyZsG
 vIXLHNYtxVZEfKigCSK6dEm9Uv39+9aBvACOJPRs9ZzjCPEKpi8l4z0av+SGCon9baxEzq/Gv1Q
 11zYQTp4d8jybE40KLw==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b71a8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=stkexhm8AAAA:8 a=9ixwO7orowKNaoYbMdkA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_230058_657829_36DCBF8A 
X-CRM114-Status: GOOD (  20.25  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


On 2026-12-17T01:48:27+00:00, Hangtian Zhu <hangtian.zhu@oss.qualcomm.com> wrote:
> On 2026-12-16T10:43:09+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> > On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> > > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > > that advertise radar_detect_widths with num_different_channels > 1,
> > > even when a driver intentionally supports multi-channel operation
> > > involving DFS (for example, DFS + non-DFS AP). This blocks
> > > registration of such valid combinations.
> > > 
> >
> > You make that sound like it should be obviously ("valid combinations")
> > but I don't think it is.
> >
> > Cf ETSI EN 301 893 V2.2.1:
> >
> > 4.2.6.2.4 In-service monitoring
> > 4.2.6.2.4.1 Definition
> > In-service monitoring is the process by which an RLAN device monitors
> > each operating channel for the presence of
> > radar signals.
> > 4.2.6.2.4.2 Limits
> > In-service monitoring shall be used to monitor each operating channel.
> > In-service monitoring shall start immediately after the RLAN device has
> > started transmissions on a channel.
> > During in-service monitoring, the RLAN device shall be capable of
> > detecting any of the radar test signals that fall
> > within the ranges given by table D.4 with a level above the radar
> > detection threshold defined in table D.2.
> > The RLAN device shall conform to the minimum detection probability
> > associated with a given radar test signal as
> > defined in table D.5.
> >
> > johannes
> Thanks, "valid combinations" was too strong, and I will revise that wording.
>
> The intended configuration has one channel requiring DFS and another
> non-DFS channel; this is not intended to relax radar-detection requirements.
> Clause 5.4.8.2.1.5(b) allows simultaneous transmissions on other operating
> channels during the in-service monitoring test, but the applicable
> radar-detection requirements still need to be met.
>
> We will share radar-detection performance test results for this concurrent
> configuration to address your concern.
Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
Setup: DFS AP on channel 100 (20 MHz) with UDP downlink targeting ~30%
channel loading; non-DFS AP on channel 1 with continuous STA-to-AP ping.

Radar: ETSI EN 301 893 V2.1.1 Reference (1 us pulses, 700 pulses/s, 18
pulses per burst). Generator output: -15 dBm; estimated DUT input: -62 dBm.

Result: 20/20 radar detections. Channel 1 ping continued in every trial.


