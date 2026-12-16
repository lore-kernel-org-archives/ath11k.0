Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F145F606A31F
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 09:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xwhoa4q4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWlTy7gc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fO1S631F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=; b=Xwhoa4q4QHQ1tB
	LS7qqvZkGc1iXYkUUrpNWsZfn+8q82LCYfLNQvyFfDME5xXYmBaB1wHb5wQZpq0C7eDUOZsv7ubxX
	DC5gA/5fLHo7rWfDkLQKB9/ihzvKNOKSvuIRYG915wN82a7BrMcAbo99bBDXn8LOn1l675riZj6tn
	sDlMIgP4z4g33//3fjMOkuPG02tK6MgWtsONOwXfnv9IKVE4i6L5AJ55rGq22oB23OiXslfnh9JR+
	XxxekKOLw5GvPPoimM+vRte0/Cnt1bUUomUh+v9bVI+fMlGRbpLM6SaLC/N0+tX1g2umI5JOlRt0l
	FuDZg/6XK7jClzHC82RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlbU-0000000DBpl-16iQ;
	Wed, 16 Dec 2026 09:47:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlbR-0000000DBp1-43MD
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 09:47:19 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHlN3827996
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 09:47:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=; b=GWlTy7gcdgbE7wen
	1d98AZoGESqTrn1Y5TGTmHlS/pekcGB8O/OjQ+Xzn3joTXVtze8709wOrOztTQHQ
	yoWiXcD7MOg/xEw5bysWmsI0W3ER56GSCPlcknG1KGbZ0Mbos/hKTjslKNgU3TNT
	pMpTYgHYC2RnPEMVlpYaiJniy/eiANAiLJQ9jJUBtoLKrf3TZomMBNl4BZatUbF7
	W8wBPQ8xeYG7aJM2L2DvFrE7XbLleAkaCEt5tnbCdQ26F+9RTnFC3BguE7wjCuBV
	k5lJc160an/Tck7ozMtADvXqFYYe1yUb4mG4spdOgwQ/bNThkXqsMK9MIAhZ6kfi
	2l//QA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3829-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 09:47:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1764888a91.3
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 01:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414437; x=1798019237; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=;
        b=fO1S631FGRGho6ZrWRcxu0SXpzfY917075w1pXRGjw07cYPovIDNTHy6yNk2rrUz9F
         rPgLuocIVmc+mJWTVOCTYszipJDCuVxDntPmuRSLttr8AdiTaCeTtYZ+8Wm1t0EwEUOQ
         QPkijtuCqu61N6ZCu94ltQNEsW6C8MtamTqPirOELb5u9TA+pdPW6Lmmctl3VD2SVjJe
         mgsQPBIW2zHJ2w+EK1QAY3xhg+bQh/zbsIIwDBiFTUcTIv8Rg9uL9tWcDcfzVlUj792G
         N6/bKvA7klekyQiuYSCE0E+I2xHGkpFJk4ODkfsrBfVGajt1fvxr+FvulkcIFUsrpAh7
         nWCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414437; x=1798019237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgcOZ+gg3DXLvyBccMmdQ8muoC7Mj13BFT2WT6bJ40I=;
        b=FXGAoWPa3su/TkcfzzdqSmWNWhJrfDiRfdQI7XvtNx/yyY0kVwYH+ZL1bSMZSHoZLk
         seQQCpzhvyJ7OZqDaom6MWzI/jWKUdWPyIYEKBWvjiuvwiDQhpueSmG08ZIKeQHvcz23
         4g5Lws5m0kJ5Ywx/A2kVQlE5uZqyd44HRNLpbMoPKjhHtygqbK+rTErxw5jribEoxkB4
         uFBd8puoH87O8+zMXgT+QmhYaVH1hNvJpVtUy8P9Xv0zFcRR91Hgay1Vo6mP/zAtYqhc
         xMn21iD1KfLX+Cxjkvpxlzgf0lICd7iJLyEaVrECIHdrZGfWlrbg0afUw3U8o05O+yqt
         Wdbw==
X-Forwarded-Encrypted: i=1; AL+hErECSUPy+nYxyB2MY7ODH++q4SMfvIbUI+26H7hFe3RIILm32IhlQyDk6/E8DkVimD496hNx2dA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnsvBvIGKCr46F/BJ4VgpkY2xZEfF4w0gf2agZ91+gSKMJT4LP
	5rJEvy+9SYk+5PKddnj0I3n5IrGj83JZPDkaM8bUNaLKKxKM4CtQokKLyRX45uNfQ6xS6Qr7k6k
	Hery7JNR0GntDhp796ConG9JHrkQ918nWSm5hgz3acmasEvqgQEOT/4V+pzBkvUxz
X-Gm-Gg: AZFdTZe6GXHSa6ZnByzUAkLJ186HRvoHfZsf5UKVUb8dsoyCRh9vDuIhmxfpVglxPwr
	GmwThrFOuZdL/jD/oSwqLtNSv5QmCBCr3Q3aKB9y52LNcODSxlTBU4hYQcHwq1rWth61Zqfa72T
	S0qzfM8KhpIDlwauwpQJ/wHIuO6RDmUwITs5up/kXqxoRUtrJv2hDd+egNslZVqLTd7qVIex+SM
	l1JS4ebDroCJENZTOt7Kj6UXXaDKGe1neIpc6ENNqWIneF2VrJe+buS4tuOm1hhm2Lt1g6Eze2a
	hGEhZzkTECRlvS+JCnA4A5raZ9Tb35JSyjQngd8zafULaO96fjGteTJaXAq3umnSJ4knfAMSbgq
	ikCpzKCnNcBJ/hM6jppnus/SioxY/M5KRTBIUD2e0QBvlyWwu6zXhZtt3+G1hw8/mp/W4jKg3fZ
	7etwJNzQkDW2w7CtXqFyG3ujp0sSWg2gaW
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1820683a91.34.1797414436348;
        Wed, 16 Dec 2026 01:47:16 -0800 (PST)
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1820667a91.34.1797414435889;
        Wed, 16 Dec 2026 01:47:15 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f0ad447d3asm1560090b3a.52.2026.12.16.01.47.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:47:15 -0800 (PST)
Message-ID: <64c43141-15e7-4865-9b7c-dadff0e80c7e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:17:10 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer
 setup/teardown mismatch
To: Gaole Zhang <gaole.zhang@oss.qualcomm.com>, ath11k@lists.infradead.org,
        linux-wireless@vger.kernel.org, jeff.johnson@oss.qualcomm.com,
        baochen.qiang@oss.qualcomm.com, rameshkumar.sundaram@oss.qualcomm.com
Cc: gaolez@qti.qualcomm.com, miaoqing.pan@oss.qualcomm.com,
        hangtian.zhu@oss.qualcomm.com
References: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mWAuR9K9vk1QKpjsRBHoUGp9xSebk2nh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX2rXb3g2KMovV
 y/ZGRkFcuLHI9buS7pi/cQlMvwFjEACqRfkrfBzyd+HOTuw82CBhoD/T1G6X+rIDinbns6UgYo4
 7g9yCflDsYN12VOcEowzTLRXOcSSfvcItW1XZyQ31tDKuRsTyLAPadUjswUr+SUver8YDnLnnR8
 eoG6anfL7PZUnmWYMILhYfffoVB9OphsvNJh+i9hgbCuFiy2hb0hfzhE059Z3fc890LkhGzcjQe
 fyI721x4zImu/zHrlHhIbQG888jsSaTjq2QhS5rMBxVl3GArrKJZKcBxXkfrQfJZ+GemaYcFxm4
 ShMfzaUpsBHao3fVOxk4KLrA1YFB1EVUGUbDoYurNX5IxHPyqHxGvcgd8MdrV0i/ShRnEIJOMRh
 L7S9Fa5eEPtAVcWDYsDhzb1+q6T/FrBbC4hrDUrzU1RLzz4HgCtdsiV4fWEu+eM11TMrwl5JLIo
 I0e/2qJq1rBxSsIU+9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX5DHQDfqbh1Qj
 ul7aeK1F2Sfiy2p4yRwucVltPIjTYF4FGlgoAzp2l51oE/3IMupp2ZVZnc0FA7vbUspz+IkV/Uc
 pyGgZBXYYJrA2I+FVgQVJBOWxZxAhSU=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b225e25 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=b3mHnLxli88V-SqsUroA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: mWAuR9K9vk1QKpjsRBHoUGp9xSebk2nh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014718_012739_1D211E56 
X-CRM114-Status: GOOD (  12.96  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-12-2026 15:08, Gaole Zhang wrote:
> From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> 
> ath11k_dp_pdev_free() unconditionally deletes ab->mon_reap_timer, but
> the timer is initialized from ath11k_dp_rx_pdev_srng_alloc() only for the
> !rxdma1_enable path. On hardware where rxdma1_enable is true, pdev
> allocation can complete without initializing the timer. Driver removal
> then calls timer_delete_sync() on the uninitialized timer.
> 
> The same lifetime mismatch can also be hit during ath11k_dp_pdev_alloc()
> error unwinding if RX pdev allocation fails before the timer setup.
> 
> mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
> initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
> can fail, and guard it with the rxdma1_enable check. Apply the same check
> in ath11k_dp_pdev_free() and in ath11k_dp_rx_pktlog_start()/stop(), which
> also access the timer, so the timer is only set up, armed and deleted on
> chips that actually use it.
> 
> Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1
> 
> Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
> Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> Signed-off-by: Gaole Zhang <gaole.zhang@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

