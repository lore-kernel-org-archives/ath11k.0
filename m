Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0FD606A32E
	for <ath11k@archiver.kernel.org>; Mon, 30 Nov 2026 04:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C98F4mel;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WnANXqE1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fcH/kIbVpPKkwi3OIg7/Fs9v+F2Ba+cZUswopWkBwV0=; b=C98F4melYEeHawmLOMRuKbX+cL
	SfhO9pAg1YRvzDheNSuWyxj1b3Jm69db1A5EVeeqxnnlj13myO6EQiYCQatBm32GzFYiVaVfHncBl
	3DziiInebQvI4kHmjgI6GUmA2d7YPZ8kyFpEnnGyYEuywQjRuSowE9LIXignPOJaGlh5p9BMJ2eBt
	u2G5FdkXnAtN7KpZxoPDDYo9OARI9YDfyrGugcAKUOHyM/9r7u372i6e+NZrQdBafXR9ROhOGdtrh
	AKVJ0SQjxs0EbZf4SkIjaNBn9ktjZBRgHgOB/dRgiIFkNi4haRU00NuBapYG+lygqGrXMpktWUjoX
	zpgr2fwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtP0-00000003EKt-2lfD;
	Mon, 30 Nov 2026 04:54:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtOz-00000003EKW-0GB3
	for ath11k@lists.infradead.org;
	Mon, 30 Nov 2026 04:54:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3177260A58;
	Mon, 30 Nov 2026 04:54:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796014447;
	b=cZcQblZ0tUDC2hzg2fSIs+2Fm8pW4UC3GM4yIinHyy3Ktn9Egxl3PInFR51AgBa8S1uK
	 dn9yWsc1XwtNVulHcfmUBhJYfk+8ohp75kGJ3t2++aKXqhiPEYvbUWAph5mRgGWwV9Lst
	 Z4KuQPYspUihaL2lbmWm2Z3+UKYGVjwZ9k9JUnO8s6Bw2wf1Pf3NAobaD3X+AMdwFKaEY
	 E3y5vq67AYN/o/IElDEtlT88eJjUIe/JaiBEN5mMnVixO4+h8vUsF8egpTmoCGHv7RGhu
	 wBJFmX5tiDstBYTmjzGg9uFHlS8T23ZGOIrX+PAlsOVPVVOJLbqYdweYcXyKbt6BSGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796014447;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fcH/kIbVpPKkwi3OIg7/Fs9v+F2Ba+cZUswopWkBwV0=;
	b=YdYqiEQZGgRk9zLmDfLNxiN7R/VKJ7XkNBo3RYpkdJCxlAh65Nsz/V8PhDDhO7iHVkSM
	 kB6zrnE7h+fBZrwFp6S12+Pf0F6EpSUZQ5ABKS6D/4Lecl9fpnvWzvETNIuy+YPW0cs2X
	 WqL011Uq7hpXbQAoT812MwmcFAUwuBXSvyrIBsBY/pbCVj1q57Gu3TxsByc07+E8Kc4rX
	 P+c/mlwOp7GUY6/UeFJtm1XA3kZ+43G4NhIVxTpMavN1omGdE9Zl/t5A8rDnAMqTLsw5k
	 c6YYpuljf6DtaV1CDk3cSNdRgLrFdXYda7Z/E3megK7uUzU5Qtrbz/8yyp5MamGXd+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 253111F00898;
	Mon, 30 Nov 2026 04:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796014447;
	bh=fcH/kIbVpPKkwi3OIg7/Fs9v+F2Ba+cZUswopWkBwV0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WnANXqE1I9GfIuLuL7E3yzYfRQ/dPTX1ztKTNmVzXE7+K0NQUGqHvdr7J/avxuWVr
	 8CkRc1YT3nxGM51HSWm58Sf/moMbLKPoLVJEh30mYEI235Uq3j+eUfsY7lytWiqw0d
	 38yjSdtuGfEvvesXTsXMREt7nDJktdyH2UG8zyIo4mmtTKzvhxFMYtiX8tMYVsrEfT
	 syswylK0jPy5s3xWDKRFwG5qaL4Gwcjd3UNCo9dIthNEGLmNv4IfdOlUV1+IPGaeBh
	 FE1diWf9rJLtTHS3Ei0kPL+eR5B4tl3Z8+67h2NRkYAuMIV+LP4sDiId6wmWHs0B/g
	 1HPs085sAR7mQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA53E4E699;
	Mon, 30 Nov 2026 04:53:58 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 22:53:59 -0600
Subject: [PATCH ath-next] wifi: ath11k: set the group keys again after a
 channel switch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-b4-ath11k-csa-group-keys-v1-1-63fbdb792656@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGYBDWsC/yWMQQqDMBAAvyJ77kI31Yj9SvEQ01W3QpRsLIr49
 6btcRhmDlCOwgr34oDIb1GZQwa6FOBHFwZGeWYGczWWyDTYlejSSDShV4dDnNcFJ94Vm97yrab
 aVraCnC+Re9l+6wfkBANvCdq/0bV7sU/fM5znB711QZmGAAAA
X-Change-ID: 20261129-b4-ath11k-csa-group-keys-9f6e37176565
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796014438; l=4273;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=2tZ0Ub1P7SDgKF1+uG0GjenmB/jubGeWpTLB90uZJss=;
 b=sV/GAAzqQtSb/EYnMm4vxkFTrgOi3YdqBEooo9+xtoLrPiSRy4RzbGhZ4qzNKsyw/Th2GhrOZ
 G0LppnlE3hUAFruHoMereQgdjlk9oOFJMOWf7ShLhC3rXN58w0yp9Vp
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

After a channel switch an AP vdev goes on sending its group addressed
frames under the group key index it used before the switch, and the
firmware does not take the next new group key for them. hostapd rotates
the group key to the other index, the driver installs it, the firmware
acknowledges it, and the frames still go out under the old index. A
station that was associated across the rotation holds both keys and
notices nothing. A station that joins after it is given the new key
only and cannot decrypt a single group addressed frame, so no ARP
request and no DHCP answer sent as a broadcast reaches it, until the
next rotation gives the old index a new key: a day later with
hostapd's default.

Seen on IPQ8074 with WLAN.HK.2.9.0.1 and on IPQ6018 with
WLAN.HK.2.5.0.1, on every BSS of the radio, with the vdev restart of
ath11k_mac_update_vif_chan() as well as when the vdevs are stopped and
started again. A monitor shows the group frames under the old key
index with their packet numbers running on.

The first group key command after the switch is the one that has no
effect on the key the firmware transmits with. Setting an unchanged
key again never moves that key, which is why setting the keys again
when the first station joins (commit 97acb0259cc9 ("wifi: ath11k: fix
group data packet drops during rekey")) does not cure a BSS in this
state. But sent right after the switch, for the keys already in place,
it costs nothing and the rotation's key that follows is taken. It does
not restart the packet numbers of the keys either, so stations already
associated are not disturbed.

Set the group keys of an AP vdev again once it is up on the new
channel. On IPQ6018 a station that joined after a switch and one
rotation was deaf in each of three runs without the change and
decrypted both BSSs of the radio with it; on IPQ8074 both BSSs
decrypted after each of two switches and rotations with it.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: IPQ6018 hw1.0 AHB WLAN.HK.2.5.0.1-03982-QCAHKSWPL_SILICONZ-3
Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on Arista APs running OpenWrt (a C-360 with IPQ8074, a W-318 and
a C-200 with IPQ6018), on test networks: elsewhere multicast-to-unicast
hid it. Tested on those boards with Linux 6.18 and ath11k from
backports 7.2 carrying the same change, on 2.4 GHz only; not yet on
5 GHz, on a QCN9074, or with a station associated across the switch.
On ath-next the patch is compile-tested only.

A question for Qualcomm: is it known that the first group key command
after a vdev restart does not change the key index the firmware
transmits group frames with, and is it fixed in a later build?
---
 drivers/net/wireless/ath/ath11k/mac.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..345a6d7607be2 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7854,6 +7854,22 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 				    arvif->vdev_id, ret);
 			continue;
 		}
+
+		/* After a channel switch the firmware goes on sending group
+		 * addressed frames under the key index it used before, and
+		 * the first group key command after the switch does not
+		 * change that: stations that join after the next rekey could
+		 * not decrypt them until the rekey after it. Set the group
+		 * keys again as they are, so that the next new key is taken.
+		 * This neither restarts their packet numbers nor changes the
+		 * key in use.
+		 */
+		if (arvif->vdev_type == WMI_VDEV_TYPE_AP) {
+			ret = ath11k_set_group_keys(arvif);
+			if (ret)
+				ath11k_warn(ab, "failed to set group keys of vdev %d after channel switch: %d\n",
+					    arvif->vdev_id, ret);
+		}
 	}
 
 	/* Restart the internal monitor vdev on new channel */

---
base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
change-id: 20261129-b4-ath11k-csa-group-keys-9f6e37176565

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



