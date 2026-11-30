Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2C6606A325
	for <ath11k@archiver.kernel.org>; Mon, 30 Nov 2026 04:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iqMB7F8D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhxf8BJb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zYoF+e7k2OYrFLvJ/zbp7Rh1yNz+751k+GvqVHQmG4A=; b=iqMB7F8DBMMlSBlJtLpPOpfvYX
	6Ghn7j2qyOTErld8q1y+nw5QSgEqp2qMK7DZE6aQKaVaTCcIS2crmeDjpHqwNSQES/Po0//JT89Hj
	jZ3565TOCHxxt6VRQXoON6rowuVgyexjspZZIg+axXh6rLiTpCuxp97acGB60eMiES3YnazsZbAJU
	g15fBeItbSTXxazsmxb80D42byz6tJ61GkPh9I/EsneXvIOmhRFNixwE3/j7hAlWjV+MSRhQwF71R
	7iQ91p+RiwB5kzY0SGiNP9df1RneoGFFxle8HnhBE1GiQNyjdSHhomJE3AqjV2EttPb44Mcg++LmZ
	EQIWf+8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtOP-00000003EBy-2F4T;
	Mon, 30 Nov 2026 04:53:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtON-00000003EBr-3nIt
	for ath11k@lists.infradead.org;
	Mon, 30 Nov 2026 04:53:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5870B43654;
	Mon, 30 Nov 2026 04:53:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796014411;
	b=jrRE8a5VJpc4UXrYX/naLA+woz6DyznNBmhabWpMIpUogPZe9Y1kRQXXAJFII+LjtLca
	 XJEiLAy8O5929b7SOquXlj+JGo/MhMoLzIBhJ6QrwYYBi4JaURW6bPYQdtgmzTssWYb68
	 vQ71P1Sn0GdlM68B8n1ThDzYNmaPHnBdakdOeDc3mVF+HiDqKIFQ+dR+J17+esbmJf5MC
	 oVx1+2qNFmJYveKrcuuTUoeYaZkyugxj3K/aXi7WbbZJpRLqf0zc8vNxt7IiWoxyIYAwL
	 qNUAht9KdHxp1xCkeF6z9fmtyvMZ9X43baU/1+2z7eG36ZnpSKGfLPmA9L8UvIoG+HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796014411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zYoF+e7k2OYrFLvJ/zbp7Rh1yNz+751k+GvqVHQmG4A=;
	b=vBYWD054ZnhhsyuvFItVCIBaM3l7wcBROE7DRLYvY9LgptlRylqfGnM2VIgn4RMVurpc
	 4HP9sHeoMW1VHg3kOP45NtV2tfg3P9n5x8KzndvZIULL+SfQbPsWJWCDlspDXINu4wcPe
	 /tTrnoC8wliGvNuqPmOX5HFz6S8duvsU5S1WK/vfK3OLv8zwUk3GN6/cxE+mhSHVjN5VA
	 ocENrZX7vLWU05d0mRPuTvXwe22Q+hJkhugo2D74mlpHztBQDJg4uljd/kYI4iLesnySc
	 ltZV9vOqkIKS8U/wQUjLR1DSRNxGt9nhThmFo8GAMWyagROMqxVf7VX3NMaLfBShaag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D78C31F000C1;
	Mon, 30 Nov 2026 04:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796014411;
	bh=zYoF+e7k2OYrFLvJ/zbp7Rh1yNz+751k+GvqVHQmG4A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Dhxf8BJbd4SNZJUVq6q/cZPySs2Wvdj6bnHzoPEMjS0b3Rflzkknu3HnKv43LOywx
	 V+VsGuIObCHGMm/ul11jtpR8dC3t/epaEYkAd3S67c95Bd9UjFH/zRRPhGagajpleT
	 yQWoxzDNf4FvJ0JBvWX007D8s+3ZmO7lFSqNSVyIeVGbfEC1MkL04r/gU3xp705iY2
	 VsomN62UYiChimPAX0cksDQGgEqLQ8ZkbouMek+rmuX3PPrRqEXpcihDTJgSMc+hfh
	 8ffmC27lPNH0MLXyMWIT9+9FDK0cwn+28LU60QwjqXB0SHt/1gY1H63WDNNGy4or53
	 dwSTSW2eVTpHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 355954E69E;
	Mon, 30 Nov 2026 04:53:27 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 22:53:27 -0600
Subject: [PATCH ath-next] wifi: ath11k: limit number of channels per WMI
 command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-b4-ath11k-scan-chan-list-limit-v1-1-1da66fe3d94a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEYBDWsC/yWN2wrCMAyGX2Xk2oDpyqi+injR1ujioUpTZTD27
 mZ688PHf5pBuQor7LsZKn9E5VkMaNNBHmO5MMrJGNzWDURuh8ljbCPRDTXHgmsI76LN5CENex9
 SYI598APYyKvyWabfwQGsiIWnBse/o+905dzWfViWL1WOXYaMAAAA
X-Change-ID: 20261129-b4-ath11k-scan-chan-list-limit-348b8eea3846
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Kalle Valo <kvalo@kernel.org>, Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796014406; l=4337;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=Q6OYi3YiDTLObpFRUxlgDW4kDMimBhGXtX50lC+PTCI=;
 b=KzIcMFVhDOfBzR6EnbhsfjiSq+A8pmGLTEUucjmSLrU2EFstI55Yd/dbhZRRCHmN5U4krScuG
 J+t5qMNnYq9DHYCN12QO0IBbMBJpn7uJCS/YMX45rtGte2bQc3XB5/N
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

ath11k_wmi_send_scan_chan_list_cmd() splits the channel list over as
many WMI_SCAN_CHAN_LIST_CMDID commands as it takes, and sizes them from
the maximum message length the firmware reports for the WMI service at
HTC connect. The host sets up the WMI command pipe with 2048-byte
buffers (CE3 in ath11k_host_ce_config_qcn9074 and in the target CE
configuration), but QCN9074 firmware can report more than that, and a
long list then goes out as one command.

The list of a single-band radio is short enough for one 2048-byte
command anyway. A QCN9074 radio whose board data enables 2.4, 5 and
6 GHz at once has 99 channels in the US, and with the radio's vendor
WLAN.HK.2.9 build the whole list goes out as one command of 2792 bytes:

  ath11k_pci 0000:01:00.0: wmi no.of chan = 99 len = 2792 pdev_id = 1 num_sends = 0

After that the firmware answers no WMI command again, and nothing can
be started on the radio. With WLAN.HK.2.7.0.1-01744:

  ath11k_pci 0000:01:00.0: failed to start hw scan: -110
  ath11k_pci 0000:01:00.0: failed to request fw pdev stats: -110
  ath11k_pci 0000:01:00.0: Timeout in receiving vdev delete response
  ath11k_pci 0000:01:00.0: failed to delete vdev 0: -110

The firmware does not crash and MHI stays in mission mode.
WLAN.HK.2.9.0.1-02146 fails the same way; WLAN.HK.2.5.0.1-01208 runs
the same radio.

The firmware interface allows 58 channels in one command
(WMI_MAX_NUM_CHAN_PER_WMI_CMD in fw-api), and ath12k has had that limit
since commit d518b2d601ac ("wifi: ath12k: limit number of channels per
WMI command"), for the same kind of hang. Add it to ath11k. The list
above is then sent as 58 + 41 channels, and on WLAN.HK.2.9.0.1 the
radio scans all three bands and runs a monitor interface.

The change, this message and the test were written with Claude, an AI
coding assistant.

Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.9.0.1-02175-QCAHKSWPL_SILICONZ-2

Fixes: bff621fd113f ("ath11k: Send multiple scan_chan_list messages if required")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on an Arista C-460 (IPQ9574) running OpenWrt: its QCN9074 scan
radio, which has 2.4, 5 and 6 GHz in its board data, went silent at
its first interface start on WLAN.HK.2.7.0.1-01744 and
WLAN.HK.2.9.0.1-02146, and worked on WLAN.HK.2.5.0.1-01208.

Tested on that board with Linux 6.18 and ath11k from backports 7.2,
carrying the same change, on WLAN.HK.2.9.0.1-02175 as published in
networks on all three bands, and a monitor interface received on 2437,
5180 and 6135 MHz. The function is the same in ath-next. On ath-next
the patch is compile-tested only.

linux-firmware: the list went out as 58 + 41 channels, scans found
---
 drivers/net/wireless/ath/ath11k/wmi.c | 6 ++----
 drivers/net/wireless/ath/ath11k/wmi.h | 3 +++
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..543e6b682c043 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -2584,10 +2584,8 @@ int ath11k_wmi_send_scan_chan_list_cmd(struct ath11k *ar,
 		max_chan_limit = (wmi->wmi_ab->max_msg_len[ar->pdev_idx] - len) /
 			sizeof(*chan_info);
 
-		if (chan_list->nallchans > max_chan_limit)
-			num_send_chans = max_chan_limit;
-		else
-			num_send_chans = chan_list->nallchans;
+		num_send_chans = min3(chan_list->nallchans, max_chan_limit,
+				      ATH11K_WMI_MAX_NUM_CHAN_PER_CMD);
 
 		chan_list->nallchans -= num_send_chans;
 		len += sizeof(*chan_info) * num_send_chans;
diff --git a/drivers/net/wireless/ath/ath11k/wmi.h b/drivers/net/wireless/ath/ath11k/wmi.h
index b2dade0516ac7..b4bdd0cdee610 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.h
+++ b/drivers/net/wireless/ath/ath11k/wmi.h
@@ -66,6 +66,9 @@ struct wmi_tlv {
 
 #define WMI_APPEND_TO_EXISTING_CHAN_LIST_FLAG 1
 
+/* each WMI cmd can hold 58 channel entries at most */
+#define ATH11K_WMI_MAX_NUM_CHAN_PER_CMD	58
+
 #define MAX_WMI_UTF_LEN 252
 #define WMI_BA_MODE_BUFFER_SIZE_256  3
 /*

---
base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
change-id: 20261129-b4-ath11k-scan-chan-list-limit-348b8eea3846

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



