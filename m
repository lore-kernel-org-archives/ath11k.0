Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23807606A32D
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 05:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MaXFadHS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+jsKocY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=; b=MaXFadHS/msYCL
	TG4gUZJVaax0E/6VOlD3Sl88UIRT104xRZizDyMBFzw9TQd3R1GbeBULhxjPC46Zy1F+VVEUBTR74
	D/29lI5oE1XCJPgGMRdSpIz6MoAfajIkMS8oeQrG0/lhBfmRg558nY0iX+U6McIipUu+yVQDUIOQX
	JerqN5xOFWRgSlwrjCnwmUL/3dEDosBvDc4RZgZ/0pvFOTf+kurgptC2YQu5+tPHEL/RdL6QUlNXQ
	kKmqDSh8hti3UiW+QvAIlmkHvx2Ru9OzF34LZ2h5dx+OD+wsDM7ecUfEFf9rgOsju8yvedNblk5Tm
	ogRboMQnSmo8q9dUb5Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanuO-00000008FEu-3uHB;
	Tue, 08 Dec 2026 05:38:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanuN-00000008FEN-1Lii
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 05:38:36 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDIcI1775826
	for <ath11k@lists.infradead.org>; Tue, 8 Dec 2026 05:38:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=; b=NSSWdCxpUvgKqqb4
	nySwbJtL685lKU//pbhGTOn+6epg2OtNwqdEz294ZBrmeb4206PIAOkz4bGf1Yp9
	/2/VKop57RwxoWtLPMluwooYT8cGKVcB35eiev9LJLkSZi53DOyweeqnocUbYVxc
	QDcf2pXUrqCjkfLDP2wotilx3+Qsfy4HX0QO4neBImW6EuhOZATWjHKrz9ts3Pd1
	zq24Po5GD04OXiY+x/wBLtdRg6J7buhyy7eH5oVHvFylp8PauAcO3wODZrvpfQrJ
	24CWmHp2Pc+Pd59FlPWLFBa/iqg4/AQjznnVxAvpiDgIn1F6DB1TREI52oUJuXKB
	Y894lw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm9m56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 05:38:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so30998345ad.1
        for <ath11k@lists.infradead.org>; Mon, 07 Dec 2026 21:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708314; x=1797313114; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=j+jsKocYtf8Gw3mrvOddQHOQ5ZyC0XByYygen3MLU2DP3rpdwsE4XZlFWA2vPuqme2
         FWtb4YSrIhLZYxszBnDY1Ql/c+HTJND7CDA92US7JEKvWDlPwMSDXS0Ymz1UXF+DYE6I
         Bs/1skIPKL50pD6TUH0n5kxpBIua4B30pUSFWADtihortMfl2smo+UOI/7azZ7MJktn/
         yXaZc3TzBfmVZSoEvFkTdMPmLUAjtJxPr+ceI9TWXAo1if12wP5BYHfRA/dqB0otxm9T
         2ZpYjXE6N4tejrQrAKxSnJSryVGIuHlMs5WPnFXEokF1xCL2FW815rPpjBTOSmbKVUV5
         8Z/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708314; x=1797313114;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=QA5GMiehHlDPBywD+khmUniH68JKiTWbAOB+0eKRrkApY6BaOE5tLo3zr6VOlJSz7b
         32IV+VpmVowgSvxglF7ks3WaLhrSzCSiuYbauZwVetKrvxV0f+0YBzFtgd6UzhbtB3sn
         LFpsI3/HwuF068d4L4MVRBpNln7X/tbsgl9zWpXfR9zo2wwwYAoF1XHjcESXAmWJIkgq
         C9m0ztZh/TkyrzyNfuFMHwDGCzZehDYKGAELWJ6tE9eazNmZHJccL4ltauilvMb7tXaH
         WVs3lALMoQC3j+UVe+rSKcElmOLIk3fwtljVhAKYbcgh+kDbINtb1B0s+QEWFP9gD+VD
         spBg==
X-Forwarded-Encrypted: i=1; AL+hErHiyUt74+9eDkTA1l0wxEwiJPxpPfmmHQDJbPVq8iHkqhFRXB4YIiFsDUz8j3WpFrbZMvysR2I=@lists.infradead.org
X-Gm-Message-State: AB4q+uHAiqCPVZV9mcWpzo8OhEJY7/OLA6TZ8LeZkG8U5qGXr+a5+w7L
	nsM4srgtGFIHKs/e/jpL56Bc5tsihsyXmCQS6WF5F8eI0MT9CXTIMGYU3YcjQNPEaSrYFDIUgTA
	rIReGAchMPRe7CP/4pkq0apfeAVAs+jsqvehe77A2tywET3KECUTDZ1esqNbEgYex
X-Gm-Gg: AZFdTZdNK+eIf0U8Rd4Ob8QQKpUzM1T0DEgG1+M5iwJ+gvyl/Gecu5oYNBRWlYEU2Qr
	BEbKkWHSUMA5UeVVNf4krFPf9QbOezNGR3MYFqhEsCo8Sb1abTInTL9/pVEfuBt6b7RShQ5DfOM
	rAb5Tapa5M5y6fNvfKBhspj8o68poat6J+IPUvUPh4Mv0y2gZ7Qois7weAJHtlAdkhBo1lp7vFY
	Xm9NEMFXVeItcx75Cb9F5eEh/71JHgWyKyckZKjqQctxuikC5jcfLUr93pSL2vX47HuRPFy2voy
	jXsSULAvrrrpESEWQljEBn0a2X/iS+pklLU6P3JuWGQfKJNJ62pjITWyAoMDZU2hdO2NVpM30go
	Ad8K3FumZB1JM3g8gxRf2rLavt+cmH4ocBf/maW8qzyTUd9BsL3SCN7QBRGG+hAm95L3tbM8+w2
	g81WDJBpN2iqEDl0wb4TozDhFEnXP14dde84QL159gb+w=
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488512a91.17.1796708313984;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488503a91.17.1796708313549;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm6390474a12.23.2026.12.07.21.38.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Message-ID: <de57976b-0c02-42d9-8c38-54f20d1f2ef1@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:38:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] wifi: ath11k: add KUnit tests for crash recovery and
 TX status allocation
To: Yunseong Kim <yunseong.kim@est.tech>, Jeff Johnson <jjohnson@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Shashidhar Lakkavalli <slakkavalli@datto.com>,
        Kalle Valo <kvalo@kernel.org>
Cc: Jeroen Trappers <jeroen.trappers@gmail.com>,
        mike Seo <mikeseohyungjin@gmail.com>, 1152007@bugs.debian.org,
        stable@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
        John Crispin <john@phrozen.org>,
        Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261102-ath11k-oom-v1-0-f3c391bd63f3@est.tech>
 <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b1797da cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=ujTAPUWZACl3Cdm2ZhMA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX1IhcLQqrHdsn
 YUgmiH2Y1cQhHqx3rF3vPfq0hNp6axHbQE1NP6Dp3ejcA2u/NX28sbBiaeHbVZmvpzamILDpfXN
 kXBu5kw8aabtn2UIej0YdD9gIAUjpKc=
X-Proofpoint-GUID: tvzyBVddtkGGULUcQ-_LAYwLU8maP-6u
X-Proofpoint-ORIG-GUID: tvzyBVddtkGGULUcQ-_LAYwLU8maP-6u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX4NgbFfP3L4O+
 nmwTvOgya86YVXczRPFr67GkJDRdrT3RR41Zzw8xuEyddnskhpjAmxx6KQfZs+yGuItRCt4EAYK
 iOrSEb2nfzd+CX2QLrChTpG8f/zLRFybA7rityvPJm3Gp4rDWKH8yfn5S8xPxAB0F6JuFMuKZRE
 ULAJM8D7hO4VuKIkMRQQ7kWuA1POvHfq7jDdbR112A2sUjfptv5KUjqcJEIdSr92LseG1qNE54g
 3QAI/tibLQ3tJGLUdBhiAnv8jUNuklP3RAqAgpru7/C9j2sTpadubKVb/rsySXwdYmEfBlDQpC3
 bt+gp5HP4C399bkLoJNK0tdOD7jA2iD04h6Cc+FNkia62phL5/5c1IpHXXKoYShWuaoizSaiLBb
 mwqoo47eeogVptxv1ulQ9X9EcnvWBKJxcl7FwKTZMjQg8ThObDu9r9vhF5vgD5jteIvf1N8NwYF
 +jdcIdwVAik/4/1x4wA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_213835_373379_37378735 
X-CRM114-Status: UNSURE (   9.53  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> Add hardware-independent KUnit tests covering the ath11k recovery flow,
> TX status buffer allocation, error handling, and subsequent traffic
> rejection.
> 
> The test suite exercises production driver code without hardware emulation
> by stubbing firmware exchange and injecting deterministic allocation
> failures. It verifies:
> - ath11k_test_recovery_success: normal recovery flow through
>   ath11k_core_reconfigure_on_crash().
> - ath11k_test_recovery_tx_status_alloc_fail: deterministic failure
>   injection in ath11k_dp_alloc(), verifying that recovery returns -ENOMEM,
>   sets ATH11K_FLAG_CRASH_FLUSH, and leaves HAL SRNG memory allocated.
> - ath11k_test_recovery_subsequent_send_prevented: verifies that after a
>   recovery failure, subsequent attempts to transmit via ath11k_ce_send()
>   are rejected with -ESHUTDOWN without accessing hardware rings.
> - ath11k_test_recovery_resource_cleanup_and_teardown: verifies that
>   resources (IDR, tx_status) are cleanly unwound and full driver teardown
>   succeeds without double-free.
> - ath11k_test_dp_tx_status_kvmalloc: validates kvmalloc allocation and
>   kvfree teardown lifecycle.

Hmm, not really sure whether we should introduce KUnit test into ath11k. Even it makes
sense, we should not include this new feature in this BUGFIX series.

