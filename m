Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2451860A2635
	for <ath11k@archiver.kernel.org>; Tue,  8 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aLWty40L;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=GfBSwrn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b6ZKsBZD6HqorCIc468N8LipwigtRQvDrXcIsWHEebw=; b=aLWty40LYHWkFQRMX+9/6+Sf1b
	vv91rL/CWlhutQw6j+4IKAdut+FHQOMkdtfisQ563TrzKjrX5L8Tien8yJutvI00JRGUXaoBLsANZ
	XPfuE61I2SU5MHXyppVg9A5aB/Gf4mBjXG92FDkF2zLV110o0vs9JnPtrn9BBex1L6MtkN7hQzXsS
	peVWJPmTbOLCIP6LTJt/CgIu+jZ77NBgKZ3OR8YlqSg5bgOPRt+p2EdeODz6ohmF7uJLZHiEvllmP
	iUdlGigWkUpzqdmeRa0C1o/yZYUkmsgnvRYTip6YiiYK5r4SdYuLeolep0DElIx7jHiU76MLSn+wR
	lJD8ojwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXV-00000009VnF-2HbA;
	Tue, 08 Dec 2026 15:55:37 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxXM-00000009Vl0-1wKV
	for ath11k@lists.infradead.org;
	Tue, 08 Dec 2026 15:55:36 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702ddc75b;
	Tue, 8 Dec 2026 23:55:23 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/3] wifi: ath11k: fix NULL pointer dereferences in fw stats TLV parsing
Date: Tue,  8 Dec 2026 23:55:20 +0800
Message-ID: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2565de50d03a1kunma333471f7762
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUxIVhpJHxlNT0hOTBgfSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=GfBSwrn5V9eK0ZmQTUkSloLc0g8qT5h8d8MiYGX2COyp70Lue2nSSrQFSk5CfFvXw2tF1kVaAvC94ZsE1tSSSZWZjh0tiXx7ZSNR8ejNOPVnfipgT6LUUJknN/vU0M/+1twa9tR5UZ9suHzel3hB9ecV5MkRKZVMsQsJTwDsFNI=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=b6ZKsBZD6HqorCIc468N8LipwigtRQvDrXcIsWHEebw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_075530_243677_61C82BE9 
X-CRM114-Status: UNSURE (   2.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three NULL pointer dereferences in
WMI_UPDATE_STATS_EVENTID TLV parsing in
drivers/net/wireless/ath/ath11k/wmi.c reachable in softirq context:

1. Check parse->ev for NULL before dereferencing parse->ev->stats_id
   when WMI_TAG_PER_CHAIN_RSSI_STATS arrives before WMI_TAG_STATS_EVENT
   (and validate WMI_TAG_RSSI_STATS length in
   ath11k_wmi_tlv_rssi_chain_parse()).
2. Check ar for NULL after ath11k_mac_get_ar_by_pdev_id() in
   ath11k_wmi_tlv_fw_stats_data_parse() before calling
   ath11k_mac_get_arvif().
3. Check ar for NULL after ath11k_mac_get_ar_by_pdev_id() in
   ath11k_wmi_tlv_rssi_chain_parse() before calling
   ath11k_mac_get_arvif().

Each patch targets its corresponding introducing commit and is suitable
for stable backporting.

Juntao Hu (3):
  wifi: ath11k: check parse->ev before dereferencing in fw stats parser
  wifi: ath11k: check ar for NULL in
    ath11k_wmi_tlv_fw_stats_data_parse()
  wifi: ath11k: check ar for NULL in ath11k_wmi_tlv_rssi_chain_parse()

 drivers/net/wireless/ath/ath11k/wmi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

-- 
2.34.1


