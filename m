Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521685;
	b=m7hyeIR2tzDkluWA1LlNA6lpxZOU4a29BXE2Y8x7mNWcwoTPnOmPR8ZqXIu7hdAcjOAD
	 JbSGED6lbviMSNhcn35r2+c5SOaCHLHUOOD/9Dlu5HoqjI7UDpVUrYiTB13yFGVk1VpiL
	 VHYEMlHGIqQ8ymMrV+HMcLz/E8zE2oiBJomu/hJaRvPQyjpxZvx1GIQ2EkwXuUt3uuIKV
	 5rgZ5iJL9CSA+/YKN0EGPuTDqeMtXU3AWL9ptM4RGI7FvTx83D/LwCOrILQGf0a2i/sFD
	 CiqQe4BDPsD+ahC1PqSUQ3z34JQILinhAjo+UvmAqCG7Rc/t62hcWnHLro50cbQZyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Cookie;
	bh=e8WeCFS//ccrnuk6RGlMOyhq+q2lHWmj5Q9akPLb2o4=;
	b=rG1CcsoSBqqzlgZ1Khk37Uqc/9ae8GkiFhqCcoY2tCTiCknWFFsI36ICFMuUJYulcX+h
	 Kl4EtZeDs7JKbiFrnbERK+zwjFFwGypg8VxB26igzLLS8U4eU1zKB9rsIQz00CDamsLGP
	 GDV4sFzjsi0avbK7mhJvKnuYAhoXkQ7OBxKybAkKwppK38AhjRR1UEbeaoZUuOIDaL1tW
	 l2fWZRLm9049VdUXgDwsCo5Yj46C3UU8awZ779aRM6nlV8WswgAcTEp6KbR+X9QToUkU4
	 0ez7Bxz3lYnyHwDyI/T+zNbvRTp5gdT4mFPbxC2EgjjCE2NECQikPI3emrRC4TMQcWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9xhTuVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9124606A33D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 15:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9xhTuVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8F261F000DE;
	Thu, 17 Dec 2026 15:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521685;
	bh=e8WeCFS//ccrnuk6RGlMOyhq+q2lHWmj5Q9akPLb2o4=;
	h=Date:From:To:Cc:Subject;
	b=G9xhTuVzSKBA2QVXhAmteUynF5kT/hx5AgMiNyxHGpkoJwLXdt9GBOGNNW4Rea7WY
	 IQ0MFuXJtcMcP7Fmy7ic3RgqR707UOEV1KIiOCOM6MlzxjQPea14nmZfQeCA1ZKck0
	 V+W2Ultbe9pul3cqmMhcWihAwLizlqb5E2W/miO7o9AJPPAAZZ06bFkQSkrfGYaJ6a
	 wCKcgGY+BwKSZ0SDuCs/zLlYK2MXqZxwd50+WXj8lAAeSLSqAfQE34CZNAlic27JGy
	 tzsLi/o2ecCul2pzT+l8a9fpOYHwMZYHoMTAh/DXtyLgyJvZYHadIGAoesR+DEg9Dq
	 HLj725lSU5vvA==
Date: Thu, 17 Dec 2026 15:34:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Aishwarya.TCV@arm.com, linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: Test failures in pre_fault_memory_test in -next
Message-ID: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="l9pQGEQnA6NdaNDi"
Content-Disposition: inline
X-Cookie: You are magnetic in your bearing.


--l9pQGEQnA6NdaNDi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

For the past day or two there have been failures in the
pre_fault_memory selftest on several arm64 platforms:

# selftests: kvm: pre_fault_memory_test
# Random seed: 0x18a30816
# Testing guest mode: PA-bits:40,  VA-bits:48,  4K pages
# Testing memory backing src type: anonymous
# Testing guest mode: PA-bits:40,  VA-bits:48, 64K pages
# Testing memory backing src type: anonymous
# Testing guest mode: PA-bits:36,  VA-bits:48,  4K pages
# Testing memory backing src type: anonymous
# Testing guest mode: PA-bits:36,  VA-bits:48, 64K pages
# Testing memory backing src type: anonymous
#=20
# =3D=3D=3D=3D Test Assertion Failure =3D=3D=3D=3D
#   pre_fault_memory_test.c:334: !ret
#   pid=3D3310 tid=3D3310 errno=3D16 - Device or resource busy
#      1	0x0000000000402687: test_pre_fault_dirty_ring at pre_fault_memory_=
test.c:334 (discriminator 4)
#      2	 (inlined by) main at pre_fault_memory_test.c:424 (discriminator 4)
#      3	0x0000ffc9bbdb251b: ?? ??:0
#      4	0x0000ffc9bbdb25fb: ?? ??:0
#      5	0x0000000000402c2f: _start at ??:?
#   KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy
not ok 51 selftests: kvm: pre_fault_memory_test # exit=3D254

That is on i.MX8MP-EVK (4xA53, GICv3), the Arm internal CI is also
seeing this on N1SDP and TX2.

Full log:

   https://lava.sirena.org.uk/scheduler/job/396018#L3652

I've got a bisect that shows this happening due to a merge with the
kvm-x86 tree in -next but I'm not sure how accurate that is:

# bad: [7689e5ba871e9f586cf016f475187f3a31f645bd] Add linux-next specific f=
iles for 20261216
# good: [2cef5c76d98292399d687133003cc460872161fb] Merge branch 'drm-for-li=
nux-next-fixes' of https://gitlab.freedesktop.org/drm/tip.git
# good: [8ad9434335a28a826943eed95420f99b19d69f98] xen/privcmd: unregister =
xenstore notifier on init failure
# good: [113ddd8de96121a1f33ae6b8b090dd9fcd93e1ed] xen/xenbus: make XEN_BUS=
_ID_SIZE large enough for 5-digit domids
# good: [685554123e91ac288acf01230c2934e7036dfcc1] xen/pvcalls: return -EIN=
TR from recvmsg when the wait is interrupted
# good: [f03e9a4f0579f53cb258933107a4788bc67c98b5] Merge branch 'vmx'
# good: [ef4fdfd1713fe14064e974d45737c83aa218d93d] KVM: s390: Fix stale com=
ments
# good: [59b3753f37f6b057704cf6edc5e306f1f4d445a6] Merge branch 'for-7.4-fi=
xes' into for-next
# good: [db9ffbe080ece1f43a9217b077e852d35f89cab1] KVM: s390: arm64: Enable=
 SError injection
# good: [4eb034a84c85d20af82896296bb95a8b4d8ff87d] RISC-V: KVM: Flush TLBs =
before dropping mmu_lock when yielding
# good: [31f4eeaf9b7bc78f210475a551e7d61840514c03] Merge branch 'for-7.4-fi=
xes' into for-next
# good: [6c00bd9f135687f4c88609bc3b5d03076de96dfb] Merge branch 'for-7.5' i=
nto for-next
git bisect start '7689e5ba871e9f586cf016f475187f3a31f645bd' '2cef5c76d98292=
399d687133003cc460872161fb' '8ad9434335a28a826943eed95420f99b19d69f98' '113=
ddd8de96121a1f33ae6b8b090dd9fcd93e1ed' '685554123e91ac288acf01230c2934e7036=
dfcc1' 'f03e9a4f0579f53cb258933107a4788bc67c98b5' 'ef4fdfd1713fe14064e974d4=
5737c83aa218d93d' '59b3753f37f6b057704cf6edc5e306f1f4d445a6' 'db9ffbe080ece=
1f43a9217b077e852d35f89cab1' '4eb034a84c85d20af82896296bb95a8b4d8ff87d' '31=
f4eeaf9b7bc78f210475a551e7d61840514c03' '6c00bd9f135687f4c88609bc3b5d03076d=
e96dfb'
# test job: [8ad9434335a28a826943eed95420f99b19d69f98] https://lava.sirena.=
org.uk/scheduler/job/386733
# test job: [113ddd8de96121a1f33ae6b8b090dd9fcd93e1ed] https://lava.sirena.=
org.uk/scheduler/job/386590
# test job: [685554123e91ac288acf01230c2934e7036dfcc1] https://lava.sirena.=
org.uk/scheduler/job/386492
# test job: [f03e9a4f0579f53cb258933107a4788bc67c98b5] https://lava.sirena.=
org.uk/scheduler/job/385960
# test job: [ef4fdfd1713fe14064e974d45737c83aa218d93d] https://lava.sirena.=
org.uk/scheduler/job/391640
# test job: [59b3753f37f6b057704cf6edc5e306f1f4d445a6] https://lava.sirena.=
org.uk/scheduler/job/386295
# test job: [db9ffbe080ece1f43a9217b077e852d35f89cab1] https://lava.sirena.=
org.uk/scheduler/job/391348
# test job: [4eb034a84c85d20af82896296bb95a8b4d8ff87d] https://lava.sirena.=
org.uk/scheduler/job/391516
# test job: [31f4eeaf9b7bc78f210475a551e7d61840514c03] https://lava.sirena.=
org.uk/scheduler/job/386409
# test job: [6c00bd9f135687f4c88609bc3b5d03076de96dfb] https://lava.sirena.=
org.uk/scheduler/job/386051
# test job: [7689e5ba871e9f586cf016f475187f3a31f645bd] https://lava.sirena.=
org.uk/scheduler/job/396018
# bad: [7689e5ba871e9f586cf016f475187f3a31f645bd] Add linux-next specific f=
iles for 20261216
git bisect bad 7689e5ba871e9f586cf016f475187f3a31f645bd
# test job: [5277b4937260b9b1b934d5f6dd46b9080ca0e51d] https://lava.sirena.=
org.uk/scheduler/job/396886
# good: [5277b4937260b9b1b934d5f6dd46b9080ca0e51d] Merge branch 'main' of s=
sh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
git bisect good 5277b4937260b9b1b934d5f6dd46b9080ca0e51d
# test job: [31b6791a33dbfbfa6517c9165e772efcc49a2049] https://lava.sirena.=
org.uk/scheduler/job/397132
# good: [31b6791a33dbfbfa6517c9165e772efcc49a2049] Merge branch 'modules-ne=
xt' of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/modules/linux=
=2Egit
git bisect good 31b6791a33dbfbfa6517c9165e772efcc49a2049
# test job: [7d37aa09e16e1adab959730b4eae1af795475282] https://lava.sirena.=
org.uk/scheduler/job/397332
# bad: [7d37aa09e16e1adab959730b4eae1af795475282] Merge branch 'driver-core=
-next' of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/driver-cor=
e/driver-core.git
git bisect bad 7d37aa09e16e1adab959730b4eae1af795475282
# test job: [aabc07c5889aebd06cdb17bc818f5975d01ae811] https://lava.sirena.=
org.uk/scheduler/job/397463
# good: [aabc07c5889aebd06cdb17bc818f5975d01ae811] Merge branch 'for-next' =
of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox=
=2Egit
git bisect good aabc07c5889aebd06cdb17bc818f5975d01ae811
# test job: [65cf078581d8bd90a9dac46d5212afa82132a85e] https://lava.sirena.=
org.uk/scheduler/job/397616
# good: [65cf078581d8bd90a9dac46d5212afa82132a85e] Merge branch 'timers/dri=
vers/next' of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/daniel=
=2Elezcano/linux.git
git bisect good 65cf078581d8bd90a9dac46d5212afa82132a85e
# test job: [39babfb3315cd8c1cc2dbd04647df7213c648f61] https://lava.sirena.=
org.uk/scheduler/job/397781
# bad: [39babfb3315cd8c1cc2dbd04647df7213c648f61] Merge branch 'for-next' o=
f ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tj/sched_ext.git
git bisect bad 39babfb3315cd8c1cc2dbd04647df7213c648f61
# test job: [931a1d7c0468b73ab25e75ed0705f7da3e1b23a7] https://lava.sirena.=
org.uk/scheduler/job/398010
# good: [931a1d7c0468b73ab25e75ed0705f7da3e1b23a7] Merge branch 'for-next' =
of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace=
=2Egit
git bisect good 931a1d7c0468b73ab25e75ed0705f7da3e1b23a7
# test job: [77a483a99e0978f67556873cb06e4288cd209e08] https://lava.sirena.=
org.uk/scheduler/job/398559
# good: [77a483a99e0978f67556873cb06e4288cd209e08] Merge branch 'non-rcu/ne=
xt' of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/paulmck/linux=
-rcu.git
git bisect good 77a483a99e0978f67556873cb06e4288cd209e08
# test job: [42127e0ca563f31df08a025d619dbbb583af229f] https://lava.sirena.=
org.uk/scheduler/job/399249
# good: [42127e0ca563f31df08a025d619dbbb583af229f] Merge branch 'kvm-arm64/=
selftests-7.5' into kvmarm/next
git bisect good 42127e0ca563f31df08a025d619dbbb583af229f
# test job: [fac859ecd6fe989a322ca8c9e8dfb2a3428bf207] https://lava.sirena.=
org.uk/scheduler/job/399385
# good: [fac859ecd6fe989a322ca8c9e8dfb2a3428bf207] Merge branch 'kvm-arm64/=
optimize-pagesplit' into kvmarm/next
git bisect good fac859ecd6fe989a322ca8c9e8dfb2a3428bf207
# test job: [a5f825b37434ed9af3fb1fac63d15e2a6c2c7907] https://lava.sirena.=
org.uk/scheduler/job/399547
# bad: [a5f825b37434ed9af3fb1fac63d15e2a6c2c7907] Merge branch 'linux-next'=
 of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/xen/tip.git
git bisect bad a5f825b37434ed9af3fb1fac63d15e2a6c2c7907
# test job: [699ee2b61f2815d798e01cc30165d0de75a41b4e] https://lava.sirena.=
org.uk/scheduler/job/399655
# good: [699ee2b61f2815d798e01cc30165d0de75a41b4e] Merge branch 'next' of s=
sh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git
git bisect good 699ee2b61f2815d798e01cc30165d0de75a41b4e
# test job: [192845e27bb340b745a8567531c02124ab022cb5] https://lava.sirena.=
org.uk/scheduler/job/399778
# good: [192845e27bb340b745a8567531c02124ab022cb5] Merge branch 'riscv_kvm_=
next' of https://github.com/kvm-riscv/linux.git
git bisect good 192845e27bb340b745a8567531c02124ab022cb5
# test job: [6454635101b4298e9ee29ebf9c46c97c574971df] https://lava.sirena.=
org.uk/scheduler/job/399888
# bad: [6454635101b4298e9ee29ebf9c46c97c574971df] Merge branch 'next' of ht=
tps://github.com/kvm-x86/linux.git
git bisect bad 6454635101b4298e9ee29ebf9c46c97c574971df
# first bad commit: [6454635101b4298e9ee29ebf9c46c97c574971df] Merge branch=
 'next' of https://github.com/kvm-x86/linux.git

Thanks,
Mark

--l9pQGEQnA6NdaNDi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmskARAACgkQJNaLcl1U
h9BfNwf/RSb0Ubk0CSuhdKyqG5CUIqqgjrt+pz2nLv0yOPFnE1+2VJGFUPzsgbL5
50ZOx0kDgX9Vh+2u/pxR83h3wdaZRga6Kp2CBd1qWhKJu/XBOoT5F0WhVjNm7H56
tb/LCs+8gX5Lslyg+KjqSBYywY+2tdPf6Cw+hwMRY2B++0qJIOuU7HDD6QdECiTz
q5WlN96nRMBsoOzlqc+HrOKbn7vIXwdi1vh6cLOFPqIGmHTbZF8+DWqhxnge9dTu
kQJjbaKai58lJWy85gV07jwjr7KCecWstjNSnrB9UMO1Fw3Q01P3+ORNLlpUDVGz
5eKqTFwU+n0LJjWWyaBOmO8tCOoEgg==
=dIHG
-----END PGP SIGNATURE-----

--l9pQGEQnA6NdaNDi--
