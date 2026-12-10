Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FC3606A325
	for <ath11k@archiver.kernel.org>; Thu, 10 Dec 2026 02:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PxXEGlwm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okrGAyJJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTaV2xKq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+DVfBvPOBa2k+bI6RTV4T1uLop7tdP27b4QiVlmYbfI=; b=PxXEGlwmVJuxSOEQeAj3g95/0o
	clOFK9fe2Zxh4Xztn/lqSxGtD2QGMJVBEbwfvJbVAWX06HuRoGNUt1rAnQB00K+Fdcdh9hhYHoIPb
	+I08dsqICCXc9//8WjceiIi1IWMVpqRql/jivF9o67pM9sideGVg9ji9kNkpVg743aHIkacDh7K29
	QIE80uqdV6O8/UpXNxzFXDJ6Jtz2l0m+PCxDRJzYU6Y2WkAaPnzuKmXGdLBxR3ufoffbMIUMTmX9F
	i3bokRV+YM1W6NoI/BCEAfhLWatqFZVBaQzSU9RtyyphvGXDAdrqJSmYPnSmYIfgZ6PmsJdjMicoV
	hn680/HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTa9-0000000DfeT-3jss;
	Thu, 10 Dec 2026 02:08:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTa6-0000000Dfd2-2dKP
	for ath11k@lists.infradead.org;
	Thu, 10 Dec 2026 02:08:28 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ltl2C715000
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+DVfBvPOBa2k+bI6RTV4T1
	uLop7tdP27b4QiVlmYbfI=; b=okrGAyJJpAFSA8TM2hDmolF7QSXlanPSkMY8H1
	xjF1mZnwSjQq9+/fssafWWEEdnF0C/hdpERSzpCa0PJja/+XqweILafgsgdU2Dfs
	OnnzkHKED7FnEDdFsD5kSxzABfsc5s2CePwqRnxXEJoNJhq7qtqNyLY4GPJoZNTm
	K/XbrO2EKz6+MmiwoC1zexnLJtkd1SyQaGrEAlFXwpAb1oYqpxiDanBlFKIAx5tj
	tygrTdghHCK4zVsoVWGjp0zrGx22nSrh3+oxOkbEUIUieuJ7lQj92VdRItgrRtPF
	sWo7J6/u5tIG9Zm4crmcUdsa1Vt8K947bgGLWlD4VtadFc8g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591bge6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 02:08:25 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1197082b3a.3
        for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 18:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868505; x=1797473305; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+DVfBvPOBa2k+bI6RTV4T1uLop7tdP27b4QiVlmYbfI=;
        b=fTaV2xKqhpUZDkCX/M8q78lAjWdN57/ngLcYBtN7cQ5uzDG9eLgCwcktYMAt/kvIG6
         ZCGj5gYS9nLvgylPzBpJuIEHtdBdjLZy/QT7Nej3m0Fhx9Tq/pmvS59S06qsYNPrdtiJ
         w+qxU2GUhrUEGOAH3BZMFXN0qMcrHGTq3YlQ6JEPQ5z2OtFYmiRdr+YSS3fGCiMqgO33
         bZdRJS65RO/3pbKpYA262COLFK1UoSqWwVSsvWr3vpyrfQXnMte5QJZpr0YVxCHMSZC8
         DPHFj4eUzLsh8/gk+kKG2KST1oGqXCMlWcQDcQBUdNenS7NecuIv8Hq6FNg05qHlAae+
         kCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868505; x=1797473305;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+DVfBvPOBa2k+bI6RTV4T1uLop7tdP27b4QiVlmYbfI=;
        b=MFJMjVUVUJcDz718oHx+7yKlVtP/HTBuldP/qIQ4WwKD8iabgLaVbv7iIQzii9TUzN
         We8Xe3/2CcPlVT/6PTcaVbB27O26+8jUM4MgH2Q8vqrEJ1M2OpXEXd5VZifsXS3IwSyh
         zKXElrNJmAx3WAgyRnu9K++fszm2oWrLCbw/YBrM/CGiYUjb8o4uRk4qBzuSZ8xL1kxC
         9hRZcYY+BlxN3URJmlL0ik8bgL4IAwNHbktLI8t22sjD1aQXJWNZsGszqiuDmWFeCp98
         KqNju0EK9r4ywosR60117lNv/ROgLuTnBY7N8axNUVl+xT+CZIx3VgZB1i2Svy22Gzke
         uZ6g==
X-Forwarded-Encrypted: i=1; AL+hErHYRIlTzEPC1VCVGn5ZnoUTLMlXtwAmvs5kF3a8hD6br/1w3r7k/DGgbFT8fzWIK9X/CerwLjQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGll+SrJvGyJ0UJT8KgyCFSRsR74tmR2XegitQ2QuyPgtVvBhTi
	crFReOTgaiSHqrXmu08DmasvtwA0UDztCXv6qs2uqD7Z2xnJoDcB+Vs0cQoB3IJo52PTU+NsRzo
	B5jtd/1AZKA62ObC3drXF3F9x1KNagwXoOUJQWgBvycfctDHUHfkEKc5LjWxzxvFz
X-Gm-Gg: AZFdTZed3Z7+6XPRuLhQxknHog/tAJzHEjrcuikPVS9Vc/bFn+gRFAij/Nripwf0shs
	mDVPUOdMr0D5ReIs3E2YkYTvOtlZMdhaEDAectplmzSN0Q0YhxNvtUfjXpI+jNdX7t35kqppFsj
	+sDEBo6NhlBHJKvreWtuYO58OdfdJ1JzhRxT5ip4GDGgWxhpnBXRGF3fp76NZCrCBUD1hG8CgwR
	qeR7Xp/d2roNyl1E2tsDyl8H1IJALzo1fS+0fZcWKGaJJGUHooMQpZnrzMXXgi4cxUfwyJOTuEm
	uzTpwSdxQeFzCbWs1GC2oNk7TSrHHGAkfEn7ZAKLRnbis9hIrG8muvdZg4ncAIrJFkMGyUTDhhG
	ILV7HsWjnyZxm1hgfo5+bt/t6C1QVE1Tj34Lw8p8SA6TBmM9uIKBxthddKukXdEbBSOQjLFpoyX
	Cuh7enpB2oqj/nIR8i7ecbvQtX035k
X-Received: by 2002:a05:6a00:1397:b0:8b6:12fd:7286 with SMTP id d2e1a72fcca58-8e5004a08f0mr4928969b3a.58.1796868504569;
        Wed, 09 Dec 2026 18:08:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1397:b0:8b6:12fd:7286 with SMTP id d2e1a72fcca58-8e5004a08f0mr4928942b3a.58.1796868504044;
        Wed, 09 Dec 2026 18:08:24 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:23 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [PATCH ath-next v2 0/3] wifi: ath11k: simplify regdomain handling
Date: Thu, 10 Dec 2026 10:08:15 +0800
Message-Id: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI8JGmsC/3WOwW6DMBBEfyXyuUa7a8Akp/5H1INjr4PVBlKbI
 KKIf6/DCalwWWk0O2/mJRLHwEmcDi8ReQwp9F0W9HEQtjXdlWVwWQsCqhGhlmZoEb9lenZWRr4
 6Cd7VvqoModIix+6RfZgW5Fnkb9nxNIiv7LQhDX18Ll0jLv4+dkQJErC8eHcESx4++5SK34f5s
 f3tVuTzLlvyBMedvC0rxZr1xZnyf/69aaTVDtzaQZnjGtNQ5VhT7XY4asUhtcFRmUMIjdakCZT
 f4Mzz/Ae7AfeukQEAAA==
X-Change-ID: 20261106-ath11k-sync-regd-0fd6f55a2137
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: O6wisD6OF1jGXy2a4nv_FfIx-ujguNBF
X-Proofpoint-ORIG-GUID: O6wisD6OF1jGXy2a4nv_FfIx-ujguNBF
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1a0999 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ej40-m-7ightmxzfwnUA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX0OM8TqmdyM9G
 F7lUFRopeK+8KR/N9yn1I/pJLi5SlU+xdRh3Tkn5DcBrQ4Cb7EkmnR6X9tP78h1rd22FmDefoFc
 5L8Cgcf224mTmZTfKzpLbe+4LTf568o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX50p40yVUVIHT
 SKxjVZo8vFEvqdyRoxlZURE2kY7ePHrumGfVUude5i+4XCdXDBxFIg65k0w1VrCIydXyOLjNjw4
 HnOQaJ7xRwG1HEG3NtIont6HHJKYjpRWd43ESYpgQ+K2ghnQ5tMtSfE1hb1v7Xq6lFeyIEawM8M
 YmPTtGU24Pb/mF21QxiznJyCRu7ZsT23nKhF6+rQJQy48N+iwZs2A1Jipe3k77ETODwfx+bnYH6
 iLuUPtibI5mdnGpaar0m3S0wI7mE9wfej7qLmE/XzRVdoBd5y82mSJi+fo86ZThbN028Y1qhCUw
 IyEMnxR39hguxbFctewWtUI95JNCjjKHHemzLFspX1qynm6tkN5hmJqxq1higXBgcXoHzh6ALZm
 EezrlQfdI21+ib5X7XSUxOf9PF/35Tk7Np94GLWhRjMMyw1xeSru0kctcmflmV6NRfU8z+4LLGz
 picRoAFTkHkjHvG4xPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_180827_508188_6706DC27 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When firmware reports new regulatory rules, ath11k hands the regd to
cfg80211 asynchronously, and then needs a reg notifier callback and a
dedicated worker before the matching channel list reaches firmware. This
was needed because regulatory_set_wiphy_regd_sync() used to require
RTNL. Since commit 8ccf97e5f67b ("wifi: cfg80211: regulatory: stop using
RTNL") it only needs the wiphy lock, so ath11k can do the whole update
synchronously.

Patches 1 and 2 are preparation with no functional change: they move
parts of ath11k_regd_update() and ath11k_reg_update_chan_list() into
helpers, and rename ath11k_regd_update() to ath11k_reg_set_regd().

Patch 3 applies the regd with regulatory_set_wiphy_regd_sync() and sends
the channel list from ath11k_reg_set_regd() under the wiphy lock. This
removes ath11k::channel_update_work, the NL80211_REGDOM_SET_BY_DRIVER
branch of ath11k_reg_notifier() and WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER.

---
Changes in v2:
- remove the rtnetlink.h inclusion from ath11k/reg.c instead of ath12k/reg.c
- Link to v1: https://lore.kernel.org/r/20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com

---
Baochen Qiang (3):
      wifi: ath11k: factor out choosing and copying the regd to apply
      wifi: ath11k: factor out filling one channel of the scan channel list
      wifi: ath11k: apply regd synchronously and send channel list directly

 drivers/net/wireless/ath/ath11k/core.c |   2 -
 drivers/net/wireless/ath/ath11k/core.h |   5 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  19 +--
 drivers/net/wireless/ath/ath11k/reg.c  | 272 ++++++++++++++-------------------
 drivers/net/wireless/ath/ath11k/reg.h  |   5 +-
 drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
 6 files changed, 120 insertions(+), 184 deletions(-)
---
base-commit: d469021d192736fa1898371a10a24897e30ba361
change-id: 20261106-ath11k-sync-regd-0fd6f55a2137

Best regards,
-- 
Baochen Qiang <baochen.qiang@oss.qualcomm.com>


