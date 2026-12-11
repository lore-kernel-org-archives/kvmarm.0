Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970752;
	b=v+Z/Uy59lIXe5zipZU+GWc/Q4FCH+bPvOjyNol9k1YVlOF6KNBfsPx0G0Cb6FF4JveEc
	 bmEnkhVBnJZyJvlfrHKrRQ14J7/CHWene9glUWINPPqK4Jz2mVBGp+0GDGSouHgpV3uz+
	 wRieXvHkeRpD4QI660tKC7yB7nHgXt6qg17yIxIjsanEhgh+Rb/JbaJAOw36HTXxJUrx4
	 aaTga6KnrFXoPIqmrr1XshqKWtA3tjR5/1UvmDJ+uLJIhzG4ltFxiJ6kKrPNmqC3WpVsP
	 4DWYgJyzybgNwYMYTloq9ZbvW2THlkIKZSvlMJo/tyCah+v+7Io8QMzJJHt3TfpyDMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DZNo1veWLiZUVmD3HUusCV5Y1yHk73Pz56QvujZveNc=;
	b=rCgsUP3v48OB8Y7IijlWuN/KiULeATPP/BsRpg4N596z3nJYRzKDHsJ7shYEGBwyMzC2
	 bFVUU5RSBF6moX30mj1CzVx0TI0EQGQD6YuiYDHdE9r1oW3RBEa6Hq9FbEaK/IQkg/RpC
	 YQUKqlyWPFk36SV2Ns7VtOEf0BGg+rYckQ3tCT7DOA2iMP762Tpu5V+FB3GqOrYcgv/Qb
	 riZIfRLM7t4z5MikOQ+RUSFiUNi39BPA7FicsFxk1K5UOAwtEIOGcTx1DLuOcIBwcuA0i
	 J86XH/5zIIpuRNclDYHq7c2VKNv88XIsUH753/p+mU2VUuuI/MOtR+R7uf488jdp+QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ep8XSpHX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78463606A33C;
	Fri, 11 Dec 2026 06:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ep8XSpHX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970752;
	b=z9qoio6T7HWwus5b0Ar4V1BDJ4mub7qJJLlcFExZvQxCutScMCTUDZxYDpicmoMioCcI
	 VWjg+2AZHxurmcBTXQ7N0qhO3pQA/fVHkQI/JgYGYaHCKqruGMo0+dacmWMy8RAnK9Szb
	 38nEQhldFRsxyJHGAaq5R8YGawobovKT0STxUi6sqEI7a/YWLBMhqj53KhhcIHE4s3rGq
	 2LIdSiiC31ZDqOs3b6DikxgHfQ+VMfG/pEqzVRgY2ghQHibz1J3Z5e6dWpfufHWCJpq5k
	 o1DuX/tPwi6gPWtto51D+v5aKIpf9YOM5YqWGHHsMtSgFaYnWv/xZ4AKiMhAZ5C0WLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DZNo1veWLiZUVmD3HUusCV5Y1yHk73Pz56QvujZveNc=;
	b=lHMDjnaFWsCvYH+cuDbLQbKkETDXZQg49uluFwpU4/zeGT0kEGSybBszoistcJSMPCmJ
	 FVMlaMJi5stWf3Pioq08vvkdsICj915heODZmVPIW+sh51u8t31M3hyQwfGMe7hBAhPg5
	 YuRI5PFDyyhmOAV41WQakp1d7jmxBDvHzREjNNs7xfJ0saMpEOv9PkzNgmRrBSq5v3GW7
	 eofijJQbnQ0bqmeEF26L8QurxJByWjqzvomUYntGPbPCTrNo++Dk1xJcFj2mcT7c0WREl
	 u+J3HtCKV1qD8BT7rYxhlAGe9/OTHwnPZmwYuLwiV24yMJsBVfM93J46QVKg46W8bpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 965C81F00A06;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970752;
	bh=DZNo1veWLiZUVmD3HUusCV5Y1yHk73Pz56QvujZveNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ep8XSpHXxenEgq6I1Q7BFfSskdn+dPFSCyr/4gpXl2wIWiTA1NnBKe3LcG9NUWCtT
	 zqSnfe8Kp5YcgA2/24eykg/TX4E3Qs/hlvyoz/+5mJ+GP3tubPyEANGYqXBLmcpO2W
	 oVakgDyXG8XHzZxPm+cITPgHXYLuPoz28Rj6rVfW5A8lnfCOTwdFtLcOU8oa+al1M3
	 yrjW+8s+dip6TblOs5/Oeesv6fWHZHNbUmmC2nTVCMc0yoyqsZLlgl8xXvlDxsaaZG
	 qQRv9zdOskiHeu+XD8VvdslJ1YfGkOym5g4QJAVrAeXsCT7NycGhMbyxzyox4g1lY9
	 FgyhhwHpTccBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20DCA52576;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 14:32:27 +0800
Subject: [PATCH v4 1/3] KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM
 support
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-kvmarm-resend-v2-20261208-v4-1-a0e7d79a6ac0@qq.com>
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970749; l=1276;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=r0vH21d9kL3/hX1isUlmCknwo2eDn35wSem7eJzs818=;
 b=UPN28zH6pcRgycLTX+KPgUn36KCT2LcEOcaDAHZsaxmHwBI0kNdM939LJM39+kqkun+huj1mF
 uHTHf+93ug+DVxl7jKgxBJywDFnzh8PXvcdGX/uZQ42DcAx8v1UbJSl
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Marc Zyngier <maz@kernel.org>

When running on HW that supports FEAT_RAS without in-kernel support for
it, we end-up in the weird situation where some registers need to be
trapped because the guest cannot be shown any of the FEAT_RAS registers,
but the kernel doesn't know how to do that since CONFIG_ARM64_RAS_EXTN
is not selected. Bad emulation and side channels follow.

Rather than going after each and every register and complicate the code
to deal with this nonsense, mandate CONFIG_ARM64_RAS_EXTN when KVM is
enabled. Snowflakes that can't stomach the added kernel code can disable
KVM altogether, and I get some peace of mind.

Reported-by: Minhang Zhang <zhangminhang@kylinos.cn>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..ed574d42700d 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -34,6 +34,7 @@ menuconfig KVM
 	select GUEST_PERF_EVENTS if PERF_EVENTS
 	select KVM_GUEST_MEMFD
 	select KVM_GENERIC_PRE_FAULT_MEMORY
+	select ARM64_RAS_EXTN
 	help
 	  Support hosting virtualized guest machines.
 

-- 
2.25.1


