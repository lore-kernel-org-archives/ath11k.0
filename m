Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E81606A689
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 02:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FfyW2tIZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pM+LB82r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kmj5Mh/H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=; b=FfyW2tIZSpQ5jt
	m9yybJ1BsqDl8kgeOIlqR5S6eRyPMSN4Z1dSMoYUDUnKRFQn6x6+9YEtU8RhVScHYfbTRA50mnH7N
	iI2RIe6LL2M2pK29HeIj/KhJMRhArA/LqOO2k1ab/s74tL74cszsdTcFWm8RL4CpuDufY5dFJjun9
	UzL08WUIUxKLMuLDRMqZ7A5TIvWAUW29CR0eZiauP2Opk1cenopeG3/kRDEoYlW+uAJCIAVwIIUFD
	N1chF4DIUtxR0FIfq7aOHvIwjy/izsmreJJCwtvWcQ1LaIq+wafBxeXUoSmNZ2kxW3TsibWfHl0oy
	cekIhdEyBNiAqYfj3Ulg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqWZ-0000000H79m-0SlH;
	Fri, 11 Dec 2026 02:38:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqWX-0000000H79S-1wLM
	for ath11k@lists.infradead.org;
	Fri, 11 Dec 2026 02:38:18 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJk01B1778122
	for <ath11k@lists.infradead.org>; Fri, 11 Dec 2026 02:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=; b=pM+LB82rHtONLv41
	Ob3S6OwIgK+G1wkBRtcpFIcu+4/6FVGsr64dBkBUvgYFs2lGR2jZ+67q/RZnodW1
	XOLh/My/zRasV+4EvgogHkwu7yAuwV8XrNWJBl5tDjbnvWahbz52cXA1mdwBrJY2
	IoITEPW4m8Ll9v9v+xrM8fdXJfPTsvDlKTAP3/tYeYjxaRrIMD1b24TtV0EjkgXD
	OBN5ELWsbeZXsrZgZ9E1xJ/z6av7p3cL7XMwLwqtXh4Jq1BKeN+qXKKwlP6fw+Zm
	97hTywKDXP4O48wxJR+VCgeEINJaqkrt1XmEL2rzQ9w+yS/nQZgqixqYj9k40fGy
	hI0OPA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd99kq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Fri, 11 Dec 2026 02:38:16 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so578471eec.0
        for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 18:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796956695; x=1797561495; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
        b=kmj5Mh/HbmLKNG/mQboPvY1D23h4TNQq4peNa0rQkTXGV01Wvag/WNUqjKBHITYVT5
         zw8PNOuGCHDWI/Zzg2+ocMW69Q0IE4A1BFGTyrpJ6K4ND+Vti7USCOAdlEnbiwxfzjbF
         o9EcwlVMvpnXouTZdJi8Q3MA1odkwTa7e+eSLhDZJZ2TeVT/xGXx3rRTEhbDi0qX0IyH
         2yPL8sH1o9ivXhhK770uRPcxPTOJus5bnI9GlSvBpsY1kNydQoJBeGWxbot3bbiO5Qnh
         rdqf0sF9lWqPtOPARJYZALzeNNzM3FsARvFPwCjuM6hBs4tvi5AIp+1BV+EKe/0XBet3
         5HxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956695; x=1797561495;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nl4LkxIX39CvhQuVLcPzNlZAWE5Sbc94PcN+ul/6xKM=;
        b=1H+QitEc5gdbtp+5oewMLlc1vzXarBlyeSVbh+Jej6PBCe0lM3xh+3Qd4ZoGf1FcL+
         8Htts1eFLO3fbTjo9DDO19QE1UmDT3EMFh9fVgYtnrlYdtjZCdMASJrlS0xRqWffwBF6
         UTk7Jss2gWKbOATYolTi5jvg68kiALwVznudqmrn9d5L/VQyoqmw3XkjY3EM+5k5PMls
         JOafWZC5xGbYkIjHdwUnJawCZSOQDvguKxp64CsRCLAjWWApZKzVx8d2L3kRjQpGKf1L
         /ZZsceiHHwvzwXsrloULhxPYKJvLB3e59x3dwhbOaalAvLJPq7OkpH5d7+gsYi2C/1rg
         MxIw==
X-Forwarded-Encrypted: i=1; AL+hErF4f1ax8NCTcUGgVhDLBKgIDQkMaCsBSCzGGirteVLaeD5b874rSGxXBYjEMVXal5imFM2fVuI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFsWZd5/rWkMMuFowutjFgCBAiJuhZeNZr7d6IjNVZvzlLyFqDT
	NIl9AlW5k38/WFjUxk/gUMbCP70ZRn8H+QRjIfjnphktOJ5qFv+U9A49WaziL2AkjWC2o9V1DCg
	wK0GJwWw/OgdZykUYumy2r6wbeyzepP/c3yM0Hv3/Yd+G886EUQNeN9ukRVbj7zO9wWGaBnVg
X-Gm-Gg: AZFdTZf+MNv7wE/B7HhtYX+LAJVmj8Ts8pfcC35oAnYcailbCjNiQ1GZJnhsJso1IfG
	qJZkaCmkDZzL+To3epVmednOrtvvyzeGUJgZC+9DrzQOVazudgNHGUlroj5vkPxI17lsMMl0QH9
	U7hdW+MdxIMy8GBS2EMI3xfIw7IAGMQD1NQ9G3fsjZ2T0qGETzVv2Ql/CAjkVlzrE42jt2yNjJx
	mIbvEKlYus3AuIfBF3mJCv33Sey0I0PPqvxNMObNBeXBSUupzq1ZEHpGFVTEbuBGPSM9oFZjBCM
	FvYxfd0LiUf4y/hXFQOyrjWalvizGVSL4jnlmmKJmuLpkHP/zzcIdWbJIs8MOxzyMuYwfIOzswj
	aFRjBHlacJrFrodXJLPylYRa65Z2CR893Dk0tRz0dAZ8eP9YgM+BC78d3sRyUYBAn8Tvj7aG+Nq
	bSh+4giTNY+sngJ34EnmTPFT+2NKqN58IKt7bWoA==
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr1405061eec.16.1796956695147;
        Thu, 10 Dec 2026 18:38:15 -0800 (PST)
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr1405020eec.16.1796956694469;
        Thu, 10 Dec 2026 18:38:14 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm1096807eec.3.2026.12.10.18.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:38:13 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Christopher Griffin <christophergriffin05@gmail.com>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
References: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
Subject: Re: [PATCH] wifi: ath11k: read a station's TX rate under base_lock
Message-Id: <179695669368.1144685.9728704554306578866.b4-ty@b4>
Date: Thu, 10 Dec 2026 18:38:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: yItKZ2rNkkTcU9-Bb7n-sU9lPLiu1-Lf
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b6218 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-ruJuAgCEGpTjbGnoVEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: yItKZ2rNkkTcU9-Bb7n-sU9lPLiu1-Lf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX3ld1XgOp+Gxu
 B6nwxrp1c4RkHcJjLRgBHnXT/WOZPFnANP1Oqjv6AGXGPDMQDXkT8lvDvtResL/G4d/GB1MC9YZ
 y6h/i22gXuGaWBKn8R0O7w8OHhxU2SKbnsdsZn5xi9XcoUWXwo9QN5iFuW07okZMkQaVWE1WtH+
 rsHoxpTKxT0Q+zonDn4m+26Ti6fKITy+0ayuAozYep/4hJTlgUlY+z7vJyQHbBbutiSBCgUj9io
 ytZRSne3OzW513nmBs1ort/IKVin7T28dnJB20ImrvvxnlGpTbiZ7esePUfyyvlUHst9njw5+oW
 eulyyGPCOzYlgliZiZyeXusj7dIRB5iV5NANM9oRgJ+XzSmRy8SjlI+wYiUXuXH1vJZFM1CmlKc
 CPiwiuX2ke1GOikfDOvSRGdFLOWtDYtpC6hrLGAPoxehnQGwMLvAYGRMj/AqgXBY+YljPE0M5QS
 pLDIi+7l7XuEszewmMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX0HAtTyP2D07N
 jrDJmUWlJYsmabotBx2Kiq8A0RF5qoTK/fSi0jRGOKvMpA7dqYdVOYSxuJmMkwCZMDhb0D5RMgb
 dxWXsp6Yt6R5Xzcg2Li9cJE4GmComG4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_183817_643525_55EC95F1 
X-CRM114-Status: UNSURE (   8.00  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 14 Nov 2026 08:34:18 -0600, Christopher Griffin wrote:
> ath11k_update_per_peer_tx_stats() and ath11k_dp_tx_update_txcompl()
> rewrite arsta->txrate under ab->base_lock: they clear it, then fill in
> its fields one by one. ath11k_mac_op_sta_statistics() copies it into the
> station info without that lock, so a station dump that runs while a TX
> status updates the rate can copy the HE flag with an nss of 0, and
> cfg80211 warns:
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: read a station's TX rate under base_lock
      commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


