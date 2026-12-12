import Rainbow
import Lean
open Lean
set_option pp.funBinderTypes true

#print Rainbow.pairs
#print Rainbow.mass
#print Rainbow.nbr
#print Rainbow.Caps
#print Rainbow.Graph.Copy
#print Rainbow.Graph.Universal
#print Rainbow.Graph.Covers
#print Rainbow.Graph.Chain
#print Rainbow.Cactus
#print Rainbow.Graph.SplitOne
#print Rainbow.Matches
#print Rainbow.RootSupply
#print Rainbow.RootCycle
#print Rainbow.TwinPartition
#print Rainbow.ForestOver
#print Rainbow.ChainRate.unit
#print Rainbow.ChainRate.rate
#print Rainbow.ChainRate.Regular
#print Rainbow.ChainRate.Order
#print Rainbow.ChainRate.Least
#print Rainbow.ChainRate.Contains
#print Rainbow.ChainRate.Petals
#print Rainbow.ChainRate.Family
#print Rainbow.ChainRate.loose
#print Rainbow.ChainRate.DegTwo
#print Rainbow.ChainRate.Fork
#print Rainbow.ChainRate.Sizes
#print Rainbow.ChainRate.Mixed.vertices
#print Rainbow.ChainRate.Mixed.graph

-- Rainbow.Scale
#check Rainbow.ChainRate.regular
#print axioms Rainbow.ChainRate.regular
#check Rainbow.ChainRate.Regular.cube
#print axioms Rainbow.ChainRate.Regular.cube
#check Rainbow.ChainRate.Regular.log_bound
#print axioms Rainbow.ChainRate.Regular.log_bound
#check Rainbow.ChainRate.formula
#print axioms Rainbow.ChainRate.formula
#check Rainbow.ChainRate.Regular.one
#print axioms Rainbow.ChainRate.Regular.one

-- Rainbow.Trail
#check Rainbow.mem_vert
#print axioms Rainbow.mem_vert
#check Rainbow.mem_link
#print axioms Rainbow.mem_link
#check Rainbow.verts_le
#print axioms Rainbow.verts_le
#check Rainbow.links_le
#print axioms Rainbow.links_le
#check Rainbow.Trail.start
#print axioms Rainbow.Trail.start
#check Rainbow.snoc_old
#print axioms Rainbow.snoc_old
#check Rainbow.snoc_last
#print axioms Rainbow.snoc_last
#check Rainbow.add_inj
#print axioms Rainbow.add_inj
#check Rainbow.Trail.diff_snoc
#print axioms Rainbow.Trail.diff_snoc
#check Rainbow.Trail.step
#print axioms Rainbow.Trail.step
#check Rainbow.Trail.close
#print axioms Rainbow.Trail.close
#check Rainbow.verts_snoc
#print axioms Rainbow.verts_snoc
#check Rainbow.links_snoc
#print axioms Rainbow.links_snoc
#check Rainbow.Trail.clean
#print axioms Rainbow.Trail.clean
#check Rainbow.RingIn.mono
#print axioms Rainbow.RingIn.mono

-- Rainbow.Counts
#check Rainbow.mem_pairs
#print axioms Rainbow.mem_pairs
#check Rainbow.mem_nbr
#print axioms Rainbow.mem_nbr
#check Rainbow.mass_mono
#print axioms Rainbow.mass_mono
#check Rainbow.Caps.sub
#print axioms Rainbow.Caps.sub
#check Rainbow.mass_sum
#print axioms Rainbow.mass_sum
#check Rainbow.mass_le
#print axioms Rainbow.mass_le
#check Rainbow.mass_bound
#print axioms Rainbow.mass_bound
#check Rainbow.mass_rows
#print axioms Rainbow.mass_rows
#check Rainbow.across
#print axioms Rainbow.across
#check Rainbow.degree_bound
#print axioms Rainbow.degree_bound
#check Rainbow.mass_drop
#print axioms Rainbow.mass_drop
#check Rainbow.remove_loss
#print axioms Rainbow.remove_loss

-- Rainbow.Star
#check Rainbow.Sparse.used
#print axioms Rainbow.Sparse.used
#check Rainbow.Sparse.room
#print axioms Rainbow.Sparse.room
#check Rainbow.fresh
#print axioms Rainbow.fresh
#check Rainbow.next_trail
#print axioms Rainbow.next_trail
#check Rainbow.Sparse.path
#print axioms Rainbow.Sparse.path
#check Rainbow.collision
#print axioms Rainbow.collision
#check Rainbow.Sparse.cycle
#print axioms Rainbow.Sparse.cycle
#check Rainbow.big_star
#print axioms Rainbow.big_star

-- Rainbow.Peel
#check Rainbow.low
#print axioms Rainbow.low
#check Rainbow.core_loss
#print axioms Rainbow.core_loss
#check Rainbow.peel
#print axioms Rainbow.peel

-- Rainbow.Return
#check Rainbow.deep_sub
#print axioms Rainbow.deep_sub
#check Rainbow.deep_loss
#print axioms Rainbow.deep_loss
#check Rainbow.step_out
#print axioms Rainbow.step_out
#check Rainbow.return_path
#print axioms Rainbow.return_path
#check Rainbow.seed
#print axioms Rainbow.seed
#check Rainbow.return_forced
#print axioms Rainbow.return_forced
#check Rainbow.square_low
#print axioms Rainbow.square_low

-- Rainbow.Double
#check Rainbow.double_bound
#print axioms Rainbow.double_bound
#check Rainbow.targets_cover
#print axioms Rainbow.targets_cover

-- Rainbow.ListBound
#check Rainbow.sparse_lists
#print axioms Rainbow.sparse_lists

-- Rainbow.Connect
#check Rainbow.bridge_bad
#print axioms Rainbow.bridge_bad

-- Rainbow.Windmill
#check Rainbow.Blade.five
#print axioms Rainbow.Blade.five
#check Rainbow.Fan.mono
#print axioms Rainbow.Fan.mono
#check Rainbow.butterfly_iff
#print axioms Rainbow.butterfly_iff
#check Rainbow.fan_transversals
#print axioms Rainbow.fan_transversals
#check Rainbow.fan_blocks
#print axioms Rainbow.fan_blocks
#check Rainbow.fan_ring
#print axioms Rainbow.fan_ring

-- Rainbow.Fork
#check Rainbow.ChainRate.three_colours
#print axioms Rainbow.ChainRate.three_colours
#check Rainbow.ChainRate.rigid
#print axioms Rainbow.ChainRate.rigid
#check Rainbow.ChainRate.rim
#print axioms Rainbow.ChainRate.rim
#check Rainbow.ChainRate.close_fork
#print axioms Rainbow.ChainRate.close_fork

-- Rainbow.Collision
#check Rainbow.ChainRate.cross_find
#print axioms Rainbow.ChainRate.cross_find
#check Rainbow.ChainRate.disagree
#print axioms Rainbow.ChainRate.disagree

-- Rainbow.Guard
#check Rainbow.guards
#print axioms Rainbow.guards

-- Rainbow.SmallRow
#check Rainbow.mem_fault
#print axioms Rainbow.mem_fault
#check Rainbow.listed_spokes
#print axioms Rainbow.listed_spokes
#check Rainbow.listed_row
#print axioms Rainbow.listed_row

-- Rainbow.Grow
#check Rainbow.mem_ends
#print axioms Rainbow.mem_ends
#check Rainbow.EndPath.close
#print axioms Rainbow.EndPath.close
#check Rainbow.end_step
#print axioms Rainbow.end_step
#check Rainbow.thin_bound
#print axioms Rainbow.thin_bound

-- Rainbow.Rotate
#check Rainbow.rotate_root
#print axioms Rainbow.rotate_root

-- Rainbow.Radial
#check Rainbow.radial_bound
#print axioms Rainbow.radial_bound

-- Rainbow.BigSpoke
#check Rainbow.choose_block
#print axioms Rainbow.choose_block

-- Rainbow.Frequency
#check Rainbow.mentions_total
#print axioms Rainbow.mentions_total
#check Rainbow.rare
#print axioms Rainbow.rare
#check Rainbow.frequent_card
#print axioms Rainbow.frequent_card
#check Rainbow.light
#print axioms Rainbow.light
#check Rainbow.heavy_mass
#print axioms Rainbow.heavy_mass
#check Rainbow.row_sum_le
#print axioms Rainbow.row_sum_le
#check Rainbow.centres
#print axioms Rainbow.centres

-- Rainbow.Incidence
#check Rainbow.Petals.mentions_total
#print axioms Rainbow.Petals.mentions_total
#check Rainbow.Petals.rare
#print axioms Rainbow.Petals.rare
#check Rainbow.Petals.frequent_card
#print axioms Rainbow.Petals.frequent_card
#check Rainbow.Petals.rare_union
#print axioms Rainbow.Petals.rare_union

-- Rainbow.Medium
#check Rainbow.Layer.slice_card
#print axioms Rainbow.Layer.slice_card

-- Rainbow.Rank
#check Rainbow.Layer.leaves_le
#print axioms Rainbow.Layer.leaves_le
#check Rainbow.Layer.height_le
#print axioms Rainbow.Layer.height_le
#check Rainbow.Layer.height_attained
#print axioms Rainbow.Layer.height_attained
#check Rainbow.Layer.low_card
#print axioms Rainbow.Layer.low_card

-- Rainbow.Loads
#check Rainbow.Layer.load_flip
#print axioms Rainbow.Layer.load_flip
#check Rainbow.Layer.charge_flip
#print axioms Rainbow.Layer.charge_flip
#check Rainbow.Layer.Links.dest
#print axioms Rainbow.Layer.Links.dest
#check Rainbow.Layer.Links.size
#print axioms Rainbow.Layer.Links.size
#check Rainbow.Layer.Links.total
#print axioms Rainbow.Layer.Links.total
#check Rainbow.Layer.Links.cap
#print axioms Rainbow.Layer.Links.cap
#check Rainbow.Layer.Links.floor_bound
#print axioms Rainbow.Layer.Links.floor_bound
#check Rainbow.Layer.Links.cap_all
#print axioms Rainbow.Layer.Links.cap_all

-- Rainbow.Observer
#check Rainbow.Layer.visible_sub
#print axioms Rainbow.Layer.visible_sub
#check Rainbow.Layer.observer_bound
#print axioms Rainbow.Layer.observer_bound

-- Rainbow.Energy
#check Rainbow.Layer.bad_total
#print axioms Rainbow.Layer.bad_total
#check Rainbow.Layer.spill_bound
#print axioms Rainbow.Layer.spill_bound
#check Rainbow.Layer.energy
#print axioms Rainbow.Layer.energy

-- Rainbow.Row
#check Rainbow.Layer.Links.band_row
#print axioms Rainbow.Layer.Links.band_row

-- Rainbow.Local
#check Rainbow.Layer.local_square
#print axioms Rainbow.Layer.local_square

-- Rainbow.Cross
#check Rainbow.Layer.cross_square
#print axioms Rainbow.Layer.cross_square

-- Rainbow.Finish
#check Rainbow.Layer.finish
#print axioms Rainbow.Layer.finish

-- Rainbow.Bands
#check Rainbow.Layer.bands
#print axioms Rainbow.Layer.bands

-- Rainbow.Screen
#check Rainbow.Layer.screen
#print axioms Rainbow.Layer.screen

-- Rainbow.Prune
#check Rainbow.Layer.prune
#print axioms Rainbow.Layer.prune

-- Rainbow.MassBound
#check Rainbow.Layer.reduced
#print axioms Rainbow.Layer.reduced
#check Rainbow.Layer.lists_mass
#print axioms Rainbow.Layer.lists_mass

-- Rainbow.Roots
#check Rainbow.block_lists
#print axioms Rainbow.block_lists
#check Rainbow.no_roots
#print axioms Rainbow.no_roots
#check Rainbow.supply_mono
#print axioms Rainbow.supply_mono
#check Rainbow.logCard_mono
#print axioms Rainbow.logCard_mono
#check Rainbow.mem_abundant
#print axioms Rainbow.mem_abundant

-- Rainbow.Exchange
#check Rainbow.ChainRate.almost_same
#print axioms Rainbow.ChainRate.almost_same
#check Rainbow.ChainRate.exchange
#print axioms Rainbow.ChainRate.exchange

-- Rainbow.Harmonic
#check Rainbow.log_increment
#print axioms Rainbow.log_increment
#check Rainbow.harmonic
#print axioms Rainbow.harmonic

-- Rainbow.PeelEnds
#check Rainbow.ChainRate.no_three
#print axioms Rainbow.ChainRate.no_three
#check Rainbow.ChainRate.cheap_end
#print axioms Rainbow.ChainRate.cheap_end
#check Rainbow.ChainRate.peel_ends
#print axioms Rainbow.ChainRate.peel_ends

-- Rainbow.TwoPalettes
#check Rainbow.ChainRate.account
#print axioms Rainbow.ChainRate.account
#check Rainbow.ChainRate.force_fork
#print axioms Rainbow.ChainRate.force_fork

-- Rainbow.Parameters
#check Rainbow.ChainRate.parameters
#print axioms Rainbow.ChainRate.parameters

-- Rainbow.Budget
#check Rainbow.scale_large
#print axioms Rainbow.scale_large
#check Rainbow.budget_of_divisors
#print axioms Rainbow.budget_of_divisors
#check Rainbow.eventual_strong
#print axioms Rainbow.eventual_strong
#check Rainbow.eventual_budget
#print axioms Rainbow.eventual_budget
#check Rainbow.square_budget
#print axioms Rainbow.square_budget

-- Rainbow.Quotas
#check Rainbow.ChainRate.distribute_two
#print axioms Rainbow.ChainRate.distribute_two

-- Rainbow.EmbedDefs
#check Rainbow.ring_next
#print axioms Rainbow.ring_next
#check Rainbow.Rings.info
#print axioms Rainbow.Rings.info
#check Rainbow.ForestOver.info
#print axioms Rainbow.ForestOver.info
#check Rainbow.ForestOver.mono
#print axioms Rainbow.ForestOver.mono
#check Rainbow.one_ring
#print axioms Rainbow.one_ring

-- Rainbow.EmbedRings
#check Rainbow.cyclic_copy_ring
#print axioms Rainbow.cyclic_copy_ring
#check Rainbow.RingSupply.spare
#print axioms Rainbow.RingSupply.spare
#check Rainbow.tint_eq
#print axioms Rainbow.tint_eq
#check Rainbow.place_rings
#print axioms Rainbow.place_rings

-- Rainbow.Embed
#check Rainbow.layer_nested
#print axioms Rainbow.layer_nested
#check Rainbow.layer_sub
#print axioms Rainbow.layer_sub
#check Rainbow.layer_next
#print axioms Rainbow.layer_next
#check Rainbow.place_forest
#print axioms Rainbow.place_forest
#check Rainbow.layer_mass
#print axioms Rainbow.layer_mass
#check Rainbow.layer_supply
#print axioms Rainbow.layer_supply
#check Rainbow.embed_pseudoforest
#print axioms Rainbow.embed_pseudoforest

-- Rainbow.EmbedGraph
#check Rainbow.Graph.degree_two
#print axioms Rainbow.Graph.degree_two
#check Rainbow.Graph.find_cycle
#print axioms Rainbow.Graph.find_cycle
#check Rainbow.Graph.Circuit.sub
#print axioms Rainbow.Graph.Circuit.sub
#check Rainbow.Graph.Circuit.arc
#print axioms Rainbow.Graph.Circuit.arc
#check Rainbow.Graph.Circuit.two
#print axioms Rainbow.Graph.Circuit.two
#check Rainbow.Graph.Circuit.neighbors
#print axioms Rainbow.Graph.Circuit.neighbors
#check Rainbow.Graph.Circuit.exhaust
#print axioms Rainbow.Graph.Circuit.exhaust
#check Rainbow.Graph.Circuit.avoid
#print axioms Rainbow.Graph.Circuit.avoid
#check Rainbow.Graph.orient_regular
#print axioms Rainbow.Graph.orient_regular
#check Rainbow.Graph.orient
#print axioms Rainbow.Graph.orient
#check Rainbow.Graph.oriented
#print axioms Rainbow.Graph.oriented

-- Rainbow.Delete
#check Rainbow.charge
#print axioms Rainbow.charge
#check Rainbow.square_delete
#print axioms Rainbow.square_delete
#check Rainbow.forbidden_clean
#print axioms Rainbow.forbidden_clean
#check Rainbow.find_red
#print axioms Rainbow.find_red
#check Rainbow.cycle_delete
#print axioms Rainbow.cycle_delete

-- Rainbow.Finite
#check Rainbow.square_bound
#print axioms Rainbow.square_bound
#check Rainbow.square
#print axioms Rainbow.square
#check Rainbow.cycle_bound
#print axioms Rainbow.cycle_bound
#check Rainbow.bound_mono
#print axioms Rainbow.bound_mono
#check Rainbow.protected_ring
#print axioms Rainbow.protected_ring
#check Rainbow.force
#print axioms Rainbow.force

-- Rainbow.UpperCuts
#check Rainbow.Cuts.refund
#print axioms Rainbow.Cuts.refund
#check Rainbow.Cuts.spent
#print axioms Rainbow.Cuts.spent
#check Rainbow.Cuts.afford
#print axioms Rainbow.Cuts.afford
#check Rainbow.Cuts.splitCut
#print axioms Rainbow.Cuts.splitCut
#check Rainbow.Cuts.star
#print axioms Rainbow.Cuts.star
#check Rainbow.Cuts.pull
#print axioms Rainbow.Cuts.pull
#check Rainbow.Cuts.pullMany
#print axioms Rainbow.Cuts.pullMany
#check Rainbow.Cuts.base
#print axioms Rainbow.Cuts.base
#check Rainbow.Cuts.emptyReady
#print axioms Rainbow.Cuts.emptyReady
#check Rainbow.Cuts.manyZero
#print axioms Rainbow.Cuts.manyZero
#check Rainbow.Cuts.manyOne
#print axioms Rainbow.Cuts.manyOne
#check Rainbow.Cuts.stepEdges
#print axioms Rainbow.Cuts.stepEdges
#check Rainbow.Cuts.twice
#print axioms Rainbow.Cuts.twice
#check Rainbow.Cuts.cross
#print axioms Rainbow.Cuts.cross
#check Rainbow.Cuts.least
#print axioms Rainbow.Cuts.least
#check Rainbow.Cuts.clusters
#print axioms Rainbow.Cuts.clusters
#check Rainbow.Cuts.stars
#print axioms Rainbow.Cuts.stars

-- Rainbow.UpperSplit
#check Rainbow.Cuts.splitSize
#print axioms Rainbow.Cuts.splitSize

-- Rainbow.UpperPotential
#check Rainbow.Cuts.save
#print axioms Rainbow.Cuts.save
#check Rainbow.Cuts.progress
#print axioms Rainbow.Cuts.progress

-- Rainbow.UpperGrowth
#check Rainbow.Cuts.grow
#print axioms Rainbow.Cuts.grow
#check Rainbow.Cuts.mass_le
#print axioms Rainbow.Cuts.mass_le
#check Rainbow.Cuts.total_le
#print axioms Rainbow.Cuts.total_le
#check Rainbow.Cuts.mass_spend
#print axioms Rainbow.Cuts.mass_spend
#check Rainbow.Cuts.stillLarge
#print axioms Rainbow.Cuts.stillLarge
#check Rainbow.Cuts.trim
#print axioms Rainbow.Cuts.trim
#check Rainbow.Cuts.reserve
#print axioms Rainbow.Cuts.reserve
#check Rainbow.Cuts.exactOrder
#print axioms Rainbow.Cuts.exactOrder
#check Rainbow.Cuts.extend
#print axioms Rainbow.Cuts.extend

-- Rainbow.Upper
#check Rainbow.Cuts.parameters
#print axioms Rainbow.Cuts.parameters
#check Rainbow.upper
#print axioms Rainbow.upper

-- Rainbow.Realize
#check Rainbow.Realization.glue_sym
#print axioms Rainbow.Realization.glue_sym
#check Rainbow.Realization.glue_mass
#print axioms Rainbow.Realization.glue_mass
#check Rainbow.Realization.glue_cycle
#print axioms Rainbow.Realization.glue_cycle
#check Rainbow.Realization.on_set
#print axioms Rainbow.Realization.on_set
#check Rainbow.realize
#print axioms Rainbow.realize

-- Rainbow.Threshold
#check Rainbow.RingIn.copy
#print axioms Rainbow.RingIn.copy
#check Rainbow.family_budget
#print axioms Rainbow.family_budget
#check Rainbow.pseudoforest_divisor
#print axioms Rainbow.pseudoforest_divisor
#check Rainbow.pseudoforest_lower
#print axioms Rainbow.pseudoforest_lower
#check Rainbow.square_lower
#print axioms Rainbow.square_lower
#check Rainbow.cyclic_upper
#print axioms Rainbow.cyclic_upper
#check Rainbow.pseudoforest_threshold
#print axioms Rainbow.pseudoforest_threshold
#check Rainbow.cycle_threshold
#print axioms Rainbow.cycle_threshold
#check Rainbow.square_threshold
#print axioms Rainbow.square_threshold

-- Rainbow.Graph
#check Rainbow.Graph.copy_iff
#print axioms Rainbow.Graph.copy_iff
#check Rainbow.Graph.universal_iff
#print axioms Rainbow.Graph.universal_iff
#check Rainbow.Graph.threshold
#print axioms Rainbow.Graph.threshold
#check Rainbow.Graph.edge_insert
#print axioms Rainbow.Graph.edge_insert
#check Rainbow.Graph.connected_sparse
#print axioms Rainbow.Graph.connected_sparse
#check Rainbow.Graph.dense_cycle
#print axioms Rainbow.Graph.dense_cycle
#check Rainbow.Graph.unicyclic_threshold
#print axioms Rainbow.Graph.unicyclic_threshold

-- Rainbow.AnyBudget
#check Rainbow.any_budget
#print axioms Rainbow.any_budget

-- Rainbow.Simultaneous
#check Rainbow.witness
#print axioms Rainbow.witness
#check Rainbow.square_witness
#print axioms Rainbow.square_witness
#check Rainbow.simultaneous
#print axioms Rainbow.simultaneous

-- Rainbow.Forcing
#check Rainbow.ChainRate.Sizes.restrict
#print axioms Rainbow.ChainRate.Sizes.restrict
#check Rainbow.ChainRate.forcing
#print axioms Rainbow.ChainRate.forcing

-- Rainbow.Reserve
#check Rainbow.Cuts.packets_commute
#print axioms Rainbow.Cuts.packets_commute
#check Rainbow.Cuts.with_ready
#print axioms Rainbow.Cuts.with_ready
#check Rainbow.Cuts.packet_progress
#print axioms Rainbow.Cuts.packet_progress
#check Rainbow.Cuts.grow_packets
#print axioms Rainbow.Cuts.grow_packets
#check Rainbow.Cuts.trim_packets
#print axioms Rainbow.Cuts.trim_packets
#check Rainbow.Cuts.reserve_packets
#print axioms Rainbow.Cuts.reserve_packets

-- Rainbow.Width
#check Rainbow.ChainRate.width
#print axioms Rainbow.ChainRate.width

-- Rainbow.PacketPlan
#check Rainbow.ChainRate.extend_packets
#print axioms Rainbow.ChainRate.extend_packets
#check Rainbow.ChainRate.plan
#print axioms Rainbow.ChainRate.plan

-- Rainbow.ModuleColor
#check Rainbow.ModuleColor.parts
#print axioms Rainbow.ModuleColor.parts
#check Rainbow.module_realize
#print axioms Rainbow.module_realize

-- Rainbow.ThreeChain
#check Rainbow.Graph.chain_sym
#print axioms Rainbow.Graph.chain_sym
#check Rainbow.Graph.chain_loop
#print axioms Rainbow.Graph.chain_loop
#check Rainbow.Graph.chain_cactus
#print axioms Rainbow.Graph.chain_cactus
#check Rainbow.Graph.chain_free
#print axioms Rainbow.Graph.chain_free

-- Rainbow.Bouquet
#check Rainbow.Bouquets.mono
#print axioms Rainbow.Bouquets.mono
#check Rainbow.petal_card
#print axioms Rainbow.petal_card
#check Rainbow.Bouquets.info
#print axioms Rainbow.Bouquets.info
#check Rainbow.Bouquets.cyclic
#print axioms Rainbow.Bouquets.cyclic
#check Rainbow.Bouquets.oriented
#print axioms Rainbow.Bouquets.oriented
#check Rainbow.glue_injection
#print axioms Rainbow.glue_injection
#check Rainbow.glue_maps
#print axioms Rainbow.glue_maps
#check Rainbow.extend_petal
#print axioms Rainbow.extend_petal
#check Rainbow.Bouquets.extend
#print axioms Rainbow.Bouquets.extend
#check Rainbow.place_bouquets
#print axioms Rainbow.place_bouquets
#check Rainbow.two_petals
#print axioms Rainbow.two_petals
#check Rainbow.separated_petals
#print axioms Rainbow.separated_petals
#check Rainbow.bridged_rings
#print axioms Rainbow.bridged_rings

-- Rainbow.Seed
#check Rainbow.ChainRate.certificate
#print axioms Rainbow.ChainRate.certificate
#check Rainbow.ChainRate.seed_placed
#print axioms Rainbow.ChainRate.seed_placed

-- Rainbow.Fringe
#check Rainbow.ForestOver.bounds
#print axioms Rainbow.ForestOver.bounds
#check Rainbow.ForestOver.orient
#print axioms Rainbow.ForestOver.orient
#check Rainbow.fringe_layers
#print axioms Rainbow.fringe_layers

-- Rainbow.Family
#check Rainbow.ChainRate.chain_member
#print axioms Rainbow.ChainRate.chain_member
#check Rainbow.ChainRate.base_mem
#print axioms Rainbow.ChainRate.base_mem
#check Rainbow.ChainRate.base_info
#print axioms Rainbow.ChainRate.base_info
#check Rainbow.ChainRate.Petals.general
#print axioms Rainbow.ChainRate.Petals.general
#check Rainbow.ChainRate.Petals.place
#print axioms Rainbow.ChainRate.Petals.place
#check Rainbow.ChainRate.place_family
#print axioms Rainbow.ChainRate.place_family
#check Rainbow.ChainRate.contains_chain
#print axioms Rainbow.ChainRate.contains_chain

-- Rainbow.SplitOne
#check Rainbow.Graph.copy_split_one
#print axioms Rainbow.Graph.copy_split_one

-- Rainbow.Results
#check Rainbow.ChainRate.simultaneous
#print axioms Rainbow.ChainRate.simultaneous
#check Rainbow.ChainRate.restrict_copy
#print axioms Rainbow.ChainRate.restrict_copy
#check Rainbow.ChainRate.least_upper
#print axioms Rainbow.ChainRate.least_upper
#check Rainbow.ChainRate.obstruction
#print axioms Rainbow.ChainRate.obstruction
#check Rainbow.ChainRate.family_order
#print axioms Rainbow.ChainRate.family_order
#check Rainbow.ChainRate.chain_order
#print axioms Rainbow.ChainRate.chain_order

-- Rainbow.Examples
#check Rainbow.ChainRate.chain_degree
#print axioms Rainbow.ChainRate.chain_degree
#check Rainbow.ChainRate.Mixed.index
#print axioms Rainbow.ChainRate.Mixed.index
#check Rainbow.ChainRate.Mixed.build
#print axioms Rainbow.ChainRate.Mixed.build
#check Rainbow.ChainRate.Mixed.mixed_order
#print axioms Rainbow.ChainRate.Mixed.mixed_order

-- Rainbow.Separation
#check Rainbow.ChainRate.between
#print axioms Rainbow.ChainRate.between
#check Rainbow.ChainRate.chain_between
#print axioms Rainbow.ChainRate.chain_between
#check Rainbow.ChainRate.loose_contains
#print axioms Rainbow.ChainRate.loose_contains
#check Rainbow.ChainRate.longer
#print axioms Rainbow.ChainRate.longer

#print Rainbow.ChainRate.chain_order

#print Rainbow.ChainRate.family_order

#print Rainbow.ChainRate.chain_between

#print Rainbow.ChainRate.between

#print Rainbow.ChainRate.longer

#print Rainbow.ChainRate.obstruction

#print Rainbow.ChainRate.simultaneous

#print Rainbow.ChainRate.Mixed.mixed_order

#print Rainbow.ChainRate.chain_degree

#print Rainbow.ChainRate.forcing

#print Rainbow.ChainRate.force_fork

#print Rainbow.ChainRate.plan

run_cmd do
  let env ← getEnv
  let mut decls : Std.HashSet Name := {}
  for moduleName in env.header.moduleNames, info in env.header.moduleData do
    if (`Rainbow).isPrefixOf moduleName then
      for id in info.constNames do decls := decls.insert id
  if decls.isEmpty then throwError "Empty library"
  let action : CollectAxioms.M Unit := decls.toArray.forM CollectAxioms.collect
  let (_, state) := (action.run env).run {}
  for ax in state.axioms do
    unless #[`propext, `Classical.choice, `Quot.sound].contains ax do
      throwError "Unapproved axiom {ax}"
  logInfo m!"PASS transitive axiom audit for {decls.size} declarations, union {state.axioms}"
