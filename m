Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C141606A31D
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 03:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dKdXK8DO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkuczdZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WF7T73hz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=; b=dKdXK8DOcuJgrePLROx+E4mgdg
	0cUPhXahH/JIo5pX2hF13gEFJ2LeMkrBRmn5Nl5j192FT55zX3wkZlMZqa58KlwmLyLlK/eMiUJiF
	DTczn2kI3eZXtsHczDi0xZqtGbWOp5l9Xt4cUzY8TC+ZR10KvYdwHIa6cPJfU9ZRQLNkqgtxc0paV
	IccR9anUvWE1UhhqY+1ohnA6vf9K6kKnJwj7Vb4BZetwLNs1YZfmB2gXXndwjux1u5us+FsYGf11U
	2lfEOVWZl6XIxQ9ejhyfKP+eeWfa2B6JdsCjo+wxqZmuHY6WfuoA8huf5Q5e4WrEUqnKrgSk0C0Ge
	ZU0332Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1oU-0000000FbTR-35zq;
	Thu, 17 Dec 2026 03:05:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1oS-0000000FbT5-2CKy
	for ath11k@lists.infradead.org;
	Thu, 17 Dec 2026 03:05:49 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuVbB2547111
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9L
	TYGi7cGA=; b=FkuczdZUXv2HPuPDf43a6F21JlYXdFNHV6c7hYKzpQ9ffA+yEGG
	T4BtXBAarDBwhRcuXV9GsBUdT3TRTyE6sm1Tah3qn3d0C/JmjsHh/bY52C3KEhoc
	Wi68x1ixi8IOQ0vq9A7MSi4n6N00ehZAb4UsmpxOVza9lnZL6SxeL7DrtTps2dwJ
	LzbtUuYkcOtC7R8ls+7+iFWPwloAEgfokoti/SgAGJl7TGEhcOO9EumaEwwGEyJA
	uEDTo6W68Vgh7a2Khb0+fgjSRpnpAEuW4suHjeVB7g5yPQCD7hUpvdi9Icgl5NR2
	s/C33O2HMXuXN2cqSRh/uPFvGo2d1WqqT7g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9rmn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:05:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so353489a91.1
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 19:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476746; x=1798081546; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
        b=WF7T73hz2nBtawHAO2A1qNBPj/ViaDXPFIOCmhEZCkJ1WncJdWLyFT9T7E/Z4U+SIR
         3P5kEMwBS9hE51U2GAla15QxPXtpnyiFn5QZYfWcwNT7yxaOUfE34kRppiSsA/0S606a
         a9S9HbZZZDxqbc1KfnAyRtOcK0rHz8OkZG44y2+v9iENwBfHkXQMMU9mfvf4uFqmom8f
         sGjZawK2dSgp88d4qYcKuYut1JX5f4Mya9Wwxcg562cSaA13O664BimKDdVN+bUCvxVq
         cWeI+BHnCi5joY9RXksQMoxhlUr2b2HbLoOf4NVaKpOmlqU7A1dQrc1Jy4xV/PyVlfl8
         UdeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476746; x=1798081546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lblsrL3IJB/VBUdFKCSO0E1fr8wkQ40NN9LTYGi7cGA=;
        b=Uiy+mlp1gJfoCvR7c2gJ5U7lYA4urIisDOp3G71CgkW33kGzOpRtQRWkntwM17ivFQ
         Exa6nn2jvDsH6gMCGoSFSEg3VXRmcWy89gQxZwHBoRBeZl68Lpmz25aac8ZW4Bp/5oCD
         xXYH1tb9GY8iDYeyPPxPYvifpMTsvJHwSXXFLMATkg1vV37D/okRoURDjY+j1r49ipwA
         lAkjQLqDlGNtaFg3CUkA7yvfF1j+7RawjrnBdWnDaOQ4dpKCgEJtL+eA2y9rnz65oUsg
         w+nB2MFWDNIfg4QTJn5vb6+uKs1bve394TUBBd0k/QUumDbjW2jZ4tJ21SP2+4apgoQY
         TYDQ==
X-Gm-Message-State: AB4q+uHZO83ZmcpqFjy8msTbKNNPbywmKXZePLpiNUFqnokNqURMJbJG
	XqVeXZ+oDLGz6KAKUI7hXme6C6f2shQMIXdWiLUajCYw6d6U66aBBFe2VyHiAV90CmK8YfurFuK
	JiDQbPYKe+8xXXCL73+COLK+iO7Rs0QouZiwztkuNb1/24DAYe/iDIhAL903NgZFd
X-Gm-Gg: AZFdTZeE8KH3/CnzvSZtQGzS3+jDt1Wx9MdW55RXrwvmSKghfs4I6x0XLRsnTlGI1Ay
	IzmJAmFBsdCGbicf89m1yqLv6HgFykCSFB7zg53NIFZElYKXe3p75i4QYKobKaXnA0sR1YXo/aW
	HgkuiFmN+9Rypk4OwK3LSQrvhbeCfl59+PLP1hdnhlqxnBat+TxVBh4StQFbqX+C4GYcp5IAr+o
	iKE0tIvDSE95DDoOfMwyPpVm6xXk7RLZlYdViyk9sTab5nxrC1bXtD9vaq1604ppxUY4SGdvw7A
	RjtBLea3Ti/MAoR60NAHQRWIgBrEz2P/b2jUQoDpNnCMknSEdY0jBUjSek1O2dwc7ZVQQNQTIxU
	esTLv0pL6BW65fM4mAK3HIFAN4/FHWSjYj+4fz+at7FD3UEcHC3GAJmZFqJ/32Br3PUVU4SK49z
	cuF+QnDp216e4=
X-Received: by 2002:a17:90a:ec83:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b97029efd6mr293578a91.57.1797476745864;
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
X-Received: by 2002:a17:90a:ec83:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b97029efd6mr293547a91.57.1797476745390;
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:45 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 0/2] wifi: ath11k: fix firmware crash recovery when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:36 +0800
Message-ID: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: IcFs10i912f8bKGzEVIn2LUbxtf8HlE1
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23518a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=wV2vJDRBvtx1sA61hdoA:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfXzw6kvW0flktA
 kbR0k0L8Eh2cPjO5gU6GINw+YbisJGDHzwpNr16t0xZ5Kjye+sIRCzhIo6Pvgcy7R7sAB6p4ZoW
 C2gzDq4p+/ZTUEl8dRhPUbfCL3LhvO4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX1Q8ZjTx5ECKZ
 S9+uhcNBEuFd1sMGhD3Yk9fVRRrw6KidGRal99QkhZCq62ImlXjPateTHwOAPo1d6Tv+dAyrF2r
 jroIBj+y69tvqM9KaxAmDwkx3yqLvhw14ox7vyNSY4Qcj7a6UKVCTKUztmCV7W3msxGFJQCWJZQ
 FgxZSyJMagx2oC0UMuQgxkgp+E6QBzuuczih/Vy+gSLLnq6Tz6FiFgYGKmY4YkqrXiuQlC6hH9l
 gQurdeY4uKn+74YSxFTRC9OF0jQPc76up1MxG8U1vdTReaUdRYByzQGiNhvUhvCduqCJzqsyDne
 Z0dgegwG8BpL4WRaX+2D/mR0qzOEnKG97S3LWl+592pYeMrydsudMM+jeikRTdXSkgfV/5FterF
 P7/BKS9gQ9WqZEQxZZEF/JhNsA4urjj32hgkoJvGJ80mSjkH3LixcZMGFV+cDUcg9FdCGE/JSaZ
 OWAGx9AZj9z3I+F5FSg==
X-Proofpoint-ORIG-GUID: IcFs10i912f8bKGzEVIn2LUbxtf8HlE1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_190548_719923_01CE4177 
X-CRM114-Status: GOOD (  15.15  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the firmware goes into error state while the device is suspended
with WoW, the WoW resume fails. ath11k_wow_op_resume() then returns 1
so that mac80211 restarts the hardware, while the firmware is reloaded
by the reset work queued on the RDDM notification. This series fixes
two kernel crashes on this path:

 - The IRQs are not enabled again when the resume fails. When the
   firmware is reloaded they are still disabled, the HTT connection
   times out, and the next suspend crashes with a NULL pointer
   dereference in ath11k_hal_srng_access_begin() (patch 2).

 - The radio is not halted before the restart, so the old arvifs stay on
   ar->arvifs. Bringing the interface up again after the firmware is
   reloaded then corrupts the list, which caused a "list_add
   corruption" panic (patch 1).

On this device, the panic fixed by patch 1 is only reached once the IRQ
problem fixed by patch 2 is gone, so patch 1 has to be applied first.

The IRQ problem was found during suspend/resume stress testing on
QCA6698AQ hw2.1 PCI, without any special test code. The list
corruption was reproduced by forcing a firmware hang during WoW suspend
(test-only code, not part of this series), with patch 2 applied but not
patch 1. With both patches the HTT service is ready again after the
restart and the interface can be brought up without a panic. Five clean
WoW suspend/resume cycles show no regression.

This series only addresses these two crashes. It does not change any
other part of the recovery flow.

Wei Zhang (2):
  wifi: ath11k: halt the radio when WoW resume fails
  wifi: ath11k: fix IRQ imbalance when WoW resume fails

 drivers/net/wireless/ath/ath11k/wow.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)


base-commit: 79916aecb9f36c8213f7ef1024a59fb930a11839
-- 
2.43.0


