Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6E8606A31F
	for <ath11k@archiver.kernel.org>; Tue, 29 Dec 2026 01:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b/QqfSka;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B24TgOAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOwW2NgI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Subject:Cc:To:From:Date:Message-ID:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=; b=b/QqfSkauZGihT7BLAbtHsYvCc
	L7PSqH7iYPNSQz7elBI5cXetou2t9wqGnjPw7gwZLA2jOyFNNgmZxh3E0+59sm7fecYFzcFOAWtix
	evybcq9jo0J5TF2JSeUODmnH32GTrmZn0M8N7NbngadOMNiwp5qcuhtf70iP12rb3k6gsgdQMoBZl
	ElsINOmJEaRQ3Ix9E5Y2acWeuwjUTMORR4f/ouCjXgEWpu+FrAiliTFtZks6WFLNROvHYplirWciz
	NWkYNgDwJdqjAFYY7kiJI541PZwqZyKZrdp0xisXJgPD2146qT31sCOIXjDg2Hy/xT+htu244HoKM
	V8viZSGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMIC-00000003Hjh-3VDq;
	Tue, 29 Dec 2026 01:46:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMIA-00000003Hj9-0atU
	for ath11k@lists.infradead.org;
	Tue, 29 Dec 2026 01:46:23 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0BYTm1681213
	for <ath11k@lists.infradead.org>; Tue, 29 Dec 2026 01:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=; b=B2
	4TgOABrnWSpEIc9Vf3OVW48Lu4s8A69mQJX2bhCEnnkj01QVmZBmNurE2zUt4Oln
	A5YgtljF0DdjSwwADfjVi3QfRggsQpNsi8y8PAN8em01KTZt36anPECvey4yQnze
	ptmbNsPGIHPnf+NwYRrKIEexZisEDnXPMaE/I+oDWVKVgcqGNGnRUzPbdpPNkLRu
	3yn86s8gcux5BLOpq28smSp8ncgHg19FG/wt6dVvheVvpb7OIWXD0hZ+y5HjHu8x
	IcVXEgVd0ROdeCaXKPyreXE7P45sIovQcHIXTu4/V4DHEWcTr1QF+ZqF9TMtfbBE
	1KDdN3s7UkNa91iR6gEg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7h58c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 29 Dec 2026 01:46:20 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24b1c3349so3595497b3a.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 17:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798508779; x=1799113579; darn=lists.infradead.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
        b=VOwW2NgI4rwEIPTBO/RdFf03RPekMb9caTu5J1ShxGLjX8QUc621JdcZoOtnJNNIBh
         yY6Av+QkyvuBJjwCk/MpKpHvUV3KveXxUddyg24V9xJyFZYAR5khyXq5J9n/+rB4hzzT
         oyD1di2SnffaTbgwlyFUPlZeblQMlVtBsUjPxD3wS56Vs1qtcRPvQJuJzNkRe1jSTgDX
         jSxHiN6pK3Q0YMoG+WZPhm4zCZp6+E43uC7UUseCcRJJwegAdbo0b2nVi8PyxB+glQnE
         2bjxD8/uLBitKDwUypfqa98r9/zUEE0HxCDLkfQQDpe84+bU+JINxEgzFN59+GIoctdh
         8yng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508779; x=1799113579;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgLYbaxzwCCSCJdWKURMVEy5vVKksMhXKFfIqc9tJoc=;
        b=EvTfA9aUYCD8VJ5OwLEOw5JLFNWxFeVs7aEqVLmUrsmQRsBdBbaHr0mKnCPuXOwgNd
         1aJnvh8ErlwBym97EH8Nii0DHu+3yXgp0gHzczceIVr1s48wL6WmdzEC/iqoC0M2sxL8
         SmlSq00Mjwg7Z9cNwDKjRGykDRTYrOkvxr4pt2cLJgXwHWdbdq+IMMC7AR2dcojOxWpK
         KoKxdcFompbSR4yug2sus6k2VCh5dsX+Y83zvZXgJQotZkApPRYXkkPyxtMDhgzavFX8
         YVKQUzwXx5AcGPDGhB7+MuhdqtYd6KZEtZJaQLvdF0+NOFP5Ukyol55WeAAVVt5ymon9
         qVaw==
X-Forwarded-Encrypted: i=1; AL+hErFpDKqaEx42sN1869Fdyq2VygiEhyxumBaTobdoDZSbz5dkUeVz56tDg2KJIgSvwUpPjQcpQLQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHDRbh24ly1Ojl6YvYNVD0584wPI3BFLoTn8exok9rs1Azek8ri
	M86R7tiZTgILShA+24FMUdmRgwICAEHjgXg6u9g/FMgIW9EMsw9ZurJ8aBsjKCuZPdT4FbsvRH5
	2AktFs6Ry8OFF6/d4IhaUUXJfnVvzfiTsFUxyVOSbeRUE140gBQ9FTXXF3Bk3rKPH
X-Gm-Gg: AZFdTZe0j2DlOBCx+HeweB1dYSJpNkt4iZ/v04M2ASczPmSQiEZZo6plSmL0ufn5mEK
	e16cy1wsF/5trf0iTUXW/FlLyou8Y1dnKz992+x4zQhHOyII5BiB2kx3gUh33SguKgOV4FscLLJ
	4ylwB10Ezer0ON0J06ghzDUYiXLdRwu8FpRqA3kQlLpemIspcakQMPDcKnbl+HyKSLhIUGlixPh
	nY3ICb6Go54IZngW1K4h9K6DT4voTzIX35Mq1Et3lUsH3FGa1IlwdOBfcQdClgmuRk/kIxmTPTi
	Po+Kl92IogfIdxVPFwgfF8E9XVtyh15I/4eiaeJgn2ZbK24+cqy72X4Gbn2dGk/qLKL31MiBA/g
	qHzPqyKtmP5+NQh1zNIbZKEpLP2HoU6xYa32v+vvx+EzmsA==
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr16363154b3a.58.1798508779019;
        Mon, 28 Dec 2026 17:46:19 -0800 (PST)
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr16363143b3a.58.1798508778425;
        Mon, 28 Dec 2026 17:46:18 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm21333167b3a.39.2026.12.28.17.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:46:18 -0800 (PST)
Message-ID: <6b3310ea.9ac388cc.261f76.186b@mx.google.com>
Date: Mon, 28 Dec 2026 17:46:18 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel
 combinations by opt-in
In-Reply-To: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
References: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwNiBTYWx0ZWRfXwJWx16u3Rs8y
 YAitjP/CEheMnH41IMBaYCZuepaK0vmya4CzvZhuAuUu4vPjcmj+ctht4cW+U0FMsaFOppKpKAf
 eGxxsFf7Mixc2zL+NB9ypRT7uqulZ/4=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b3310ec cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=stkexhm8AAAA:8
 a=qrpsFICr_B1s7nOvd5IA:9 a=2VI0MkxyNR6bbpdq8BZq:22 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-ORIG-GUID: Rqj0yVeC2dHpFjjwt8V56j9qIkBU0_ko
X-Proofpoint-GUID: Rqj0yVeC2dHpFjjwt8V56j9qIkBU0_ko
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwNiBTYWx0ZWRfX8BFN67FGQJt3
 0KRmiepdolgZrfs16Crfwr9Et4D6mbfZD17Z13os455o/z4Bdg2pGFFILGIluk9/NZEZFHU0IbZ
 jtN3fEzQVcKrqB0zK1nOTCg/PSJ0AOzZwHm5Ng609RiepAYtLNUtdNI62p+js/XpPGoa5hly0CB
 d0/qTweQ0PqDB/DE6D4dDdg7rfGlaVdZpSrLqOOIKjpnqKkeLS9jzmqSpk9OdgneSRgeabmTlDg
 zgTMQKc5dIBokseh8xXqG+7FmoutQvsjkKTjluolSm9XN7D2UftIqWIEfzkBe6tV7031uckuQUW
 RnA7idPYHClRkdR27R9V4hmjZXQ1rnd5Lsug4o3ogsqop2RmDHs+7dSGRojlwX0JCrFTE3n6Arg
 UEjD5MEbiltcjKT1mCw0vZQa6F/nqCc+lIpQStAGV0r2b3SaWQyvtxuwMP4mgFatyLoJMNE36ri
 evyo8/3rqqIerOpJ3fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_174622_303546_C24204DE 
X-CRM114-Status: GOOD (  12.39  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


On 2026-12-28T10:15:52+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> On Wed, 2026-12-23 at 15:03 +0800, Hangtian Zhu wrote:
> > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > that advertise radar_detect_widths with num_different_channels > 1,
> > even when a driver intentionally supports multi-channel operation
> > involving DFS (for example, DFS + non-DFS AP).
>
> I don't understand how it *can* support this?
>
> I _think_ you probably want to tell a story here about multi-radio
> wiphy, or so, but ... then you need to have that story and also put it
> into the code.
>
> johannes
WCN6855 supports dual-band simultaneous (DBS) operation. ath11k enables DBS
through WMI (the control interface between the driver and firmware). The
driver manages both bands through a single firmware pdev rather than exposing
them as two separate radios to cfg80211. In DBS mode, the 2.4 GHz AP operates
without time-sharing the 5 GHz DFS channel.


