Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1DE606A336
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 01:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=foVU9HnD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW195ESP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nqj+Xd0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dYGNBh1kaQhbs0j6JUBYBOu7Qym009yPhiNNEKeu4O0=; b=foVU9HnDmGAbSsZWEPqiaC+ObG
	oxYgDJz+GV2dgr6oSIII+P/FYFB98Jvap2/ObDHgKkLXJ2xemZTx1SeTh9ZGKzJG45z+DMzkuZaHh
	vPL7OD3+Shuzqj4KjbYTxH/Ox7L4aZLSIaEgeWFYO/SsWDaBLVnHfWBm4qjYcN6/jFr/9h64/nxUh
	EAzCMOumI2z+Gsh9nDr+Lp2XxreZGxpsWfh1Jq/OVviP4AiCPIbMFcgKtPASGsEDin3oCgr2tHVud
	QU4N/c8pKpizH+OZxOpcoJEX7mJv8z51DzVrS+DS/Mq39FJ/3V2zlCtKlK/lfZA/1ofy2bEdy7GhY
	qG9QtbUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6wZ-0000000AhWs-0Pwh;
	Wed, 09 Dec 2026 01:58:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6wW-0000000AhWG-420M
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 01:58:06 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk7qk3325477
	for <ath11k@lists.infradead.org>; Wed, 9 Dec 2026 01:58:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dYGNBh1kaQhbs0j6JUBYBO
	u7Qym009yPhiNNEKeu4O0=; b=AW195ESP7wnfVWUUUDQLIv9aKcRZakBJlMV+0s
	APGQ/pm6f+jG9NgHqVd075s9OYcEr3+RSkJ94bu7Eb3hg/81FJ7JuEKsomszzZZp
	aoEmJNr6D4ikYCdnVJ4ZsvFJRqUk9ALBi53DmGUSppm8OLFMzfBJSH3o5ITb8Jnf
	CL9ca9K7sS3Pvtb4zMsELEseBbsSLxxaSM6ngu5Z7GmcT4MEHLv0JCk/A0mHzx+z
	r0f64I5ldOXrOq4ZLm8ITYkZCFCIjS+xV7rP9JtcaoAZEv1nvJi13+eRd0G650Pg
	Ii62KcYfTPw6L6TRUdv11NX1WBHd/iVzaL4gelEPwhvjT3CQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh15hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 01:58:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso5931845ad.1
        for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 17:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781482; x=1797386282; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dYGNBh1kaQhbs0j6JUBYBOu7Qym009yPhiNNEKeu4O0=;
        b=Nqj+Xd0QSscxWYkEIXCx5oTZRdfP/Hqn+xTaoNLIxND6awz0ViFoWfeqnRSlWtiJ8k
         vfrZtn6iadWv54/r+eW6K0vBI0WO4PUHj5DuGmEzoFqX8fMPdZjXIWdLvMpReqyv8dKI
         HB0+tpbUyloIGnsVM6gvXNelSNKMceEnnQg7Ybhb1/Q2HcS7cnprVnJ7QBLdWfYmafZu
         w7PhxCYbaU7N5n77yiuM3jyQZjuzpd+lA27FPrPLsqN0y8OD7RD6OE6IuIT0OxaglQvS
         Aie7qEHhFQaEs+q0f/2MShgFFX1Xa0WDSGT7XJOVzQm8pX7jgaqpxr+IKeRIWjB1ooy3
         shGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781482; x=1797386282;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dYGNBh1kaQhbs0j6JUBYBOu7Qym009yPhiNNEKeu4O0=;
        b=LY1T9JEQoxsohGktmV91toyRH2k53jR3sUZuaJaIEWy3nTBulk9JwEqZWoVOQU+/q5
         UlcrXODfinhJ0i0kAnxJE11gvnNDKWBcgD02Ti2RIfvQEUjfJEfN3Qs8pSjbVfmM8loh
         70FZYxyxlXhFP2cTSmnl074rv3fYUTlcUESAsH8Rw3YwTp8XK1U3YxwHF7zLfSdP4gA9
         zidrO9md2XCRfrmUtfcCX2GOl8GnQzeRhG9M8p0AaBjmGXBhetxG9Pzrt2qCVB2inwKY
         scLoPETsjDa4nz/fz+vXsR8P5ju/1cOTxdes36I9G5FaI33Z+8f7D240/K8l+tJyA/3H
         wdwg==
X-Forwarded-Encrypted: i=1; AL+hErFryIc5bYrh5xUmbdH4fD7NSiaiILKhIai5+dO9O7DDN+Svo+KBpj8/qrmDZtngNJFsey7u804=@lists.infradead.org
X-Gm-Message-State: AB4q+uHG3GW5XGUy8FapL+5MTSaTkwDPLCqnXWojUTqTPiLD9E5dPP35
	omNbgwLAMLieW2fuHmUioVlQVYR7DqyircSmTe6pqLmHgxXr0AOyZts5i/3aZ9URGEYS2Rjp+fI
	awmPWz+U7NEYlEcU9/3yHFaui1TgRAu8nASUHKMc1C5fcqfGMtN6yzY/Axj92v3jar5N5W28d
X-Gm-Gg: AZFdTZdXTe0Xvj9C1F+/FUZljYMcgptTcYcvIm3L4T2AJKJgg2ct5o7P4ZmV1h/wBMr
	9VqEiiy5yPh2H5JbIi8sD2yjrdrSodNAKritqGr3HdaGbobZWyVoasua/2toRoqFD+ws004HkzW
	+K7B7xo/pDmTD46wTlsAvhBs2/uLePO0N0/sR6ewFAhXJrn/IoDpVSoIoo144cHykJuZhJ9IzBz
	6D5n4IVPBYSK4Qij0MhIVRvaSNJ/+VlEi4+SPIDHzlNMrzkcDKwTdMot4I7RxIpujzL3q+ZTmkg
	MlMoEu/ZZgNjb77HI3z4gCmE/po3AHDXF+iIFvjRvWWjaBEeUyv2s/8LqgmIn8kObBoLICWo658
	893gUQkO2PCcyAS5GEnCR5b3Ue3IVVp2sPWWF8w5RHj3yMHuwLn+CvKaOMPgPuvNvTARmCvQ6TE
	neNNOaClxCZz7iQ8Fu7iNNOJBuaLss
X-Received: by 2002:a17:902:f543:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f42c56e6e4mr13791125ad.45.1796781482432;
        Tue, 08 Dec 2026 17:58:02 -0800 (PST)
X-Received: by 2002:a17:902:f543:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f42c56e6e4mr13790825ad.45.1796781481798;
        Tue, 08 Dec 2026 17:58:01 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:01 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [PATCH ath-next 0/3] wifi: ath11k: simplify regdomain handling
Date: Wed, 09 Dec 2026 09:57:03 +0800
Message-Id: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHC1GGsC/3XNwQ6CMAwG4FchOzvSdsLQk+9hPEy2waKAbkggh
 Hd34cQBLk3+/O3XmQXjnQnsmszMm8EF17Ux4ClhZa3aynCnY2YElCNCzlVfI754mNqSe1NpDlb
 nNssUoZAsnn28sW5cyTuL27w1Y88esald6Ds/rb8GXPtjdkAOHPD8tPoCJVm4dSGk3596l13Tp
 HGs5kAbB/ccio4uVEGZNpJyfeCIjUNixxHRIYRCSpIEwu44y7L8ATeREKBRAQAA
X-Change-ID: 20261106-ath11k-sync-regd-0fd6f55a2137
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX2rHD6kzUMA/Z
 LM0+RCFMmcmCgZgF4OdxdVVmSOBlcU133bnIxLAxNux98uqTxinKjej+RzSRpvFqL+SOy9XYRZi
 W+pXoGCb9Rirngr6OHnurjuj2fHVftz50AX6yngCKEKWCbVAmuHitr2FLkgijVqMRIQx8cfWDzq
 Bb+IiLuOBaFozH8Q/Pv0zjpifb8AR6Tqlfup/SKR9zMyhO+068uxe5fcOH5ubGQpwan9R+j8J9V
 EAMkbq73HoeutaXnfdSEE0/oLG/fV5dlxOhMBk5rt+/oqVxcX+hhWMMKzFDNZ6ACtTnT33qpESk
 qWAEB1LWUEj0tg21Id3NcSqs/g/1QQCVND4mg+9kurR8gYOck8gEmpQI6HweFjipd0NhNir0vBA
 lkZ4onocUvrtMk7MM37kPvmLkIkGrUjSdiuc7endw54kdnL/TVJVpJOvf5U689FKSrJbvo5poNc
 RKlo8TUCmgvTBjYnM1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX7rGiHSeeP2QN
 eJYEMr342g+2eVIdpwhlO69HWjfJNKHlbI0EjM6D7cnYRF0Z4Si3eiWVvWBaw3bVQixvhIR3e6t
 31hH8t3T8NQUDRpsGB86APCuVLOgo6E=
X-Proofpoint-GUID: eCCOptr1nS95x8eHlhlMAkGt-gFk4LIn
X-Proofpoint-ORIG-GUID: eCCOptr1nS95x8eHlhlMAkGt-gFk4LIn
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18b5ab cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ej40-m-7ightmxzfwnUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_175805_126401_367A5F44 
X-CRM114-Status: GOOD (  10.32  )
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
Baochen Qiang (3):
      wifi: ath11k: factor out choosing and copying the regd to apply
      wifi: ath11k: factor out filling one channel of the scan channel list
      wifi: ath11k: apply regd synchronously and send channel list directly

 drivers/net/wireless/ath/ath11k/core.c |   2 -
 drivers/net/wireless/ath/ath11k/core.h |   5 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  19 +--
 drivers/net/wireless/ath/ath11k/reg.c  | 270 ++++++++++++++-------------------
 drivers/net/wireless/ath/ath11k/reg.h  |   5 +-
 drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
 drivers/net/wireless/ath/ath12k/reg.c  |   1 -
 7 files changed, 120 insertions(+), 183 deletions(-)
---
base-commit: d469021d192736fa1898371a10a24897e30ba361
change-id: 20261106-ath11k-sync-regd-0fd6f55a2137

Best regards,
-- 
Baochen Qiang <baochen.qiang@oss.qualcomm.com>


