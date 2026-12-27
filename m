Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB33606A31A
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s+VxgmZT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L7B66MrK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QTN6r5Bs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BOv2ILRD9+/z3ePq8/9kvVlMUUv5P4Mz20URA2bM09s=; b=s+VxgmZT1k3nu2uoBb2zTLTAXn
	bO5MGgc5W3SX+Ci7Fxiu4nvFmjQPacStsit1i4pILqZkYhJmo9heHyMvyZm0Ev2Quaq4rbxW+V/Tr
	b7dTRPftSTb1ionGEiR+oM7KRZFK1nIwwiHCCHXTp/Gv9ZcOrGFcJ6YdaznaIsSKgp8nGFr9UbyHP
	EsyJxHlzBWvgpN2QRgAkE+qSc7VwPDvHVW/cYpfTa94UYqj/glYi2iHVD2w8br1LE2PlM3pnxh17S
	X3bRIoACrLTx8xYE6Pv3HaHVI4vazpizq4KaBLgjGVKOOJKUtBDCIe32UrlPa2+TwBGxJ275BulAa
	rsjgaufg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtNy-00000001DkK-0wJa;
	Sun, 27 Dec 2026 18:54:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtNu-00000001Dk0-30h9
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:54:24 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBo7ew077452
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BOv2ILRD9+/z3ePq8/9kvV
	lMUUv5P4Mz20URA2bM09s=; b=L7B66MrKfv+GXATNCm+nj/CkpHs8EE3i1LuE+R
	aJVQLMhGo4NHRhq4DEZG/e6x7NH263a9wtHOnzFpD0CsLjDVO36FtjH75qSmhp/A
	T8f66mPXu3Tdu0E56eNCkzhKMINijeRxk7hNjxe0yO1GnmsqhYUOCsGWkRSXZ3GC
	f249MgG1ySAr1Bm/qVrHEdmPLiQU3GZQTGq6MpUleDsZBEZCTcZoV5MvZuQmWs03
	O2Vh5Zn7YCKA7xeSOSQNVOCFerN4zp/pOkVVOWVB7dI2MnuD7bCw1pzdYfZ6KKAl
	ZB+zuv1GfbcL/Y9vV9N/gxbb4jLzy8CHcBZOmnroJRllWRJA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0txeh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593a2dso31247885a.0
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397661; x=1799002461; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BOv2ILRD9+/z3ePq8/9kvVlMUUv5P4Mz20URA2bM09s=;
        b=QTN6r5BsLGlI8GQnX+VpydJP3ZPrpflC3sFGynQlSd3iUiXnN5tWlXE9ImdGUm1WHW
         XWUB11eUjzEOpxVUgEiCoQX518e4m+4xMA2QYsa3qK14IIQltRnDTaKL/dFBsaIwq34e
         ZQqt2XCofC+fJUPPAgwGkd5Kn8dWy5NWlXY4RlEUg1B41ZQYCuIQBxeOpCXPcKpKfgmv
         khtRVReUEgmpGsDmh64h6nkf0cmIqEIjoOilTb37toMi1OBKbmApW2n+OSFpkUAzXC9F
         gWr4U4Isi1Q7++GOaTAj+qKARzT7m68SI34lXBc4hacDDJ4EQjD75QpAenTkHSnr/6s6
         9oxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397661; x=1799002461;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BOv2ILRD9+/z3ePq8/9kvVlMUUv5P4Mz20URA2bM09s=;
        b=gZfw45NttctoWGIU4cQUchbw/h7tNJpQS/HkZuQf792DB12KH8ptRkVA4ZKhPCrwMV
         p34O3hWxMFlQkLTc+5siWleYZAW5Ck6SlyZQW0zrdb4mQ9VyAB0PyexD5ar/cbwH81DZ
         DuefPy51g9EcqLW1hWT+EmMUkFOeOPHb+3AlBynDpnUS3SdXKJW5CuCxnvtGfuhYyR0Z
         h3GxTkIwSJ7RrGkw1nF+FRyXv+fDW971jWDc7Hys06P7LMduEHWd9Vmj682811YtpYgK
         nCTS6sG4/YsRN1TkDT85AFsiSDbhu5T6FsO2q343HKeY3w2C8y6uBiyi2evz5riJ8zC9
         fI0g==
X-Forwarded-Encrypted: i=1; AL+hErHf75LOjaCzsBQhz5orckufnbvjb9TWAf1TOH2kG/LG2yo8fizrfKZwAuCVa/Amj/W3Iru6+5s=@lists.infradead.org
X-Gm-Message-State: AB4q+uHx7yjpMY9crP/tba9Fa4yhFAj3Qb73mv1LCxwpQPdl3isEPRzf
	AqE5HzsLF9vLOl0cZ3zcfiovu6TNweXd9twRiJvflk6m9ydD28qKvwPYdIJK2iStmDoMkeYs8vZ
	esUMMzGpTVJl0gGzGhI7/Cirg1qBsD7EwNVlqICMe7ORRHLvpGp9s3c4hZZNGpi9y
X-Gm-Gg: AZFdTZd50dtlhia40Fdv8wGrD8Mp87xOa/thHqTNWZFYjtIRw3upCkVlGGM3Hwmb/Vs
	+bkLMZd9wvgdNfwQyO/Doitj5Fu8WgwpdmrAPAF0Th9mC5JzzQIRId1bLTvizqvOJcPFidHzXuQ
	CfUjIfTdIeAlXV/eZxdXB/nfjwkHL8pJlRllMiUCyTRyynryJmJvRXQFr4CJnWer4fJ1aohjjVM
	HEYqCB9iDq1q2H5khRqNha/fUDx5iHMUhD3+OFJhoue7Uv4hmNxGdguWVNaKEht8mmKkwz+IFwp
	Td9unJbcM7PdkMws+b2wpd4V1otLGoCAAxy0MH6KWxpF6t9OHOZV+maL/EZ9YUUSesd1CL5W7Z5
	nyTGK56Y8FFKeBI5nhu/at2KOy2VoUpq0hHAiRo1rH73D0M1JRo5tdRzn4qeLYSudGpS9ilG5tK
	KC72h5urz1aeRoXoKbpIMGNXC2M3C7OH02aP6riaSK4xQyLm2iTA26NsZ/imuSHqKIwNIexiJJ
X-Received: by 2002:a05:620a:4110:b0:94c:9f66:c9de with SMTP id af79cd13be357-9562c7c8318mr3321562285a.73.1798397661207;
        Sun, 27 Dec 2026 10:54:21 -0800 (PST)
X-Received: by 2002:a05:620a:4110:b0:94c:9f66:c9de with SMTP id af79cd13be357-9562c7c8318mr3321557985a.73.1798397660693;
        Sun, 27 Dec 2026 10:54:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/5] arm64: dts: qcom: enable WiFi/BT on SM8350 HDK
Date: Sun, 27 Dec 2026 20:54:01 +0200
Message-Id: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMleMWsC/23N0Q6CIBQG4FdxXIc7gBJ11Xu0LhQhaSkFSjXnu
 wd6k1s3Z/u3/3z/hLxyRnl0zCbkVDDe2D4GtsuQbKv+qrBpYkYUKIeSEew7wUrAL6MNZjXw8lB
 LIliF4sfDKW3ei3a+rNmP9U3JIRGp0Ro/WPdZ5gJJvVXmsJUDwYBpQQ9k3wgBjJys9/lzrO7Sd
 l0eD0oDgf4SYkvQSChdc6GJ1lDIP8Q8z1+77lUBAgEAAA==
X-Change-ID: 20260531-sm8350-wifi-3b0659bc183a
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1928;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Yjy4FRBcuvg+mv28bfD5yBVOL3f/QOUuEVzL1MuGUNA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7MLIC1vQgFIr5Syn2M2tVT1YmE1HxKvIsoT
 hL5EYB+kfKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFezAAKCRCLPIo+Aiko
 1ZMxB/9nfaACHgb8PkX+iqA0JfqcSjZCFum7d6SsBGbe8qPNVML+2F8lKFP/CMtG1DJjGP9tJCz
 5aA1I8G/wOZfkjNyetWXfFmVJBQdC/HjlVEoewRSS1/RGB7G9i+1BsVUBAwcoU/hl67QvOznxTt
 MjKzNo9EQRix/AwysZPSF71yEU69RWo1GIEOK07z3HWsTjI6ydT4Z7fu5JepbwHVT4lLk2QiHyf
 zYdVynVhtTbckCPtMBV6t5jDflxQDWUumWzKnBHoMzcrojeeCs6QpTMSyOzZyJTSgArZ+XAft8k
 70q+alOtmBv1sV2Gw+tp3sNg4X1t4W2pTkK5RtwNDs7sGvMi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b315ede cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=nuRQXBBwBaIi6AEN5JMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX4F7rnvzseQML
 iKTPlojlGE5MiTy7cxWuMXivBCfxGmppynbjRhUNxhvu1UfYxpXiqwCGX+h5aT9oVGv0x+KV9a6
 3eq3KawWYyV+tduyyB56JOeC7IOJbB2Rnn1iTnqpRTc4/VZjeD2JGYiLiRQLhKosujlCFgmxWaP
 i2mXgi6FD94CHKP9WAoEzn0kl2A8rtKYLHoAXcE6N+NOzrdrR3WCrGmSpeiFo4onMYTfwcYIWRQ
 M+K5Yz8S7dmg+7M5d9upe7LMIKdpZq8wprc0IsAaaW7bEl9LU/rdrfh6e5Ot0uY1vYM20F4BK8g
 MyALh8cBXyZ4qL2rCVizAxvUrogJI7oEqvZ3QAlXFJUUTAVnXCuWt27avAQT6W30AWdxBpZ4PHJ
 0oaY8m9oeb4wTUlhDlB9oWz982VMRy8jjBmdWCtTAiTTJub6eDeFwCatxg1EI+mIyucZhAS9d63
 xDsmMYQ5jkTTUJDSqdw==
X-Proofpoint-GUID: qidfnEejqvoQ4GZdKXam92JPrhoJ2zvm
X-Proofpoint-ORIG-GUID: qidfnEejqvoQ4GZdKXam92JPrhoJ2zvm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXwgfcfNpXxjJ9
 OXq/sU+gPbGc84h/z+epje8TlEZxey7oTp2CXj3CLZ1OLdY0rFekfhsxy74x86PskmtbJAefLol
 9Zg77KIG7aoiWsyrM2lFTGmPkAXVuts=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105423_042564_C77BAF6D 
X-CRM114-Status: GOOD (  12.17  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SM8350 HDK has an onboard WCN6851 WiFi/BT chip, which for a long
time was not supported. Bring up different pieces required to enable
this chip.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on linux-next
- Dropped the PERST# parsing patch, already fixed upstream (Mani)
- Dropped the sm8350 PCIe DT patch, superseded by 23658da80a4f
- ath11k: added MODULE_FIRMWARE for WCN6855 hw1.1 (Sashiko)
- ath11k: changed num_vdevs back to 3, 4 crashes the firmware
- Link to v2: https://patch.msgid.link/20260608-sm8350-wifi-v2-0-efb68f1ff04c@oss.qualcomm.com

Changes in v2:
- Bumped num_vdevs to 4 to follow other similar devices (Jeff)
- Link to v1: https://patch.msgid.link/20260601-sm8350-wifi-v1-0-242917d88031@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      wifi: ath11k: enable support for WCN6851
      regulator: dt-bindings: qcom,qca6390-pmu: document WCN6851
      dt-bindings: bluetooth: qcom,wcn6855-bt: document WCN6851
      arm64: dts: qcom: sm8350: expand UART18 to 4 pins config
      arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip

 .../bindings/net/bluetooth/qcom,wcn6855-bt.yaml    |   8 +-
 .../bindings/regulator/qcom,qca6390-pmu.yaml       |   4 +
 arch/arm64/boot/dts/qcom/sm8350-hdk.dts            | 126 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |   2 +-
 drivers/net/wireless/ath/ath11k/core.c             |  97 ++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h             |   1 +
 drivers/net/wireless/ath/ath11k/mhi.c              |   1 +
 drivers/net/wireless/ath/ath11k/pci.c              |  10 ++
 drivers/net/wireless/ath/ath11k/pcic.c             |  11 ++
 9 files changed, 257 insertions(+), 3 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260531-sm8350-wifi-3b0659bc183a

Best regards,
--  
With best wishes
Dmitry


